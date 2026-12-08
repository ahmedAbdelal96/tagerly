import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/formatting/search_key.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart';
import 'sales_read_contracts.dart';

/// Bounded, presentation-oriented reads for sale entry and customer accounts.
final class SalesReadRepository {
  SalesReadRepository(this.db);

  final AppDatabase db;

  Future<List<PriceListSummary>> fetchActivePriceLists() async {
    final rows =
        await (db.select(db.priceLists)
              ..where(
                (t) => t.active.equals(true) & t.currencyCode.equals('EGP'),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.id)]))
            .get();
    return [
      for (final row in rows)
        PriceListSummary(
          id: row.id,
          code: row.code,
          name: row.name,
          kind: row.kind,
          currencyCode: row.currencyCode,
        ),
    ];
  }

  Future<SaleProductPickerPage> fetchSaleProductPicker({
    required int priceListId,
    int? locationId,
    String query = '',
    SaleProductPickerCursor? cursor,
    int limit = 20,
  }) async {
    _validateLimit(limit);
    final location = locationId ?? await _defaultLocationId();
    if (location == null) throw const ValidationFailure('location_unavailable');
    final prefix = SearchKey.normalize(query);
    final upper = '$prefix\uFFFF';
    final variables = <Variable<Object>>[
      Variable.withInt(priceListId),
      Variable.withInt(location),
      Variable.withString(prefix),
      Variable.withString(upper),
      Variable.withString(prefix),
      Variable.withString(upper),
    ];
    final cursorWhere = cursor == null
        ? ''
        : '''AND (p.normalized_name > ? OR
               (p.normalized_name = ? AND p.id > ?) OR
               (p.normalized_name = ? AND p.id = ? AND u.unit_code > ?))''';
    if (cursor != null) {
      variables.addAll([
        Variable.withString(cursor.normalizedName),
        Variable.withString(cursor.normalizedName),
        Variable.withInt(cursor.productId),
        Variable.withString(cursor.normalizedName),
        Variable.withInt(cursor.productId),
        Variable.withString(cursor.unitCode),
      ]);
    }
    variables.add(Variable.withInt(limit + 1));
    final rows = await db
        .customSelect(
          '''
      SELECT p.id, p.code, p.name, p.normalized_name, u.unit_code,
             e.price_minor, COALESCE(s.quantity_milli, 0) AS quantity_milli
      FROM catalog_products p
      JOIN product_units u ON u.product_id = p.id AND u.active = 1
      JOIN price_list_entries e
        ON e.product_id = p.id AND e.unit_code = u.unit_code
       AND e.price_list_id = ? AND e.active = 1 AND e.price_minor > 0
      JOIN price_lists pl ON pl.id = e.price_list_id AND pl.active = 1
      LEFT JOIN stock_balances s
        ON s.product_id = p.id AND s.location_id = ?
      WHERE p.active = 1
        AND ((p.normalized_name >= ? AND p.normalized_name < ?) OR
             (p.normalized_code >= ? AND p.normalized_code < ?))
        $cursorWhere
      ORDER BY p.normalized_name ASC, p.id ASC, u.unit_code ASC
      LIMIT ?;
      ''',
          variables: variables,
          readsFrom: {
            db.catalogProducts,
            db.productUnits,
            db.priceListEntries,
            db.stockBalances,
          },
        )
        .get();
    final hasMore = rows.length > limit;
    final pageRows = hasMore ? rows.take(limit).toList() : rows;
    final items = pageRows
        .map(
          (row) => SaleProductPickerItem(
            productId: row.data['id'] as int,
            code: row.data['code'] as String,
            name: row.data['name'] as String,
            unitCode: row.data['unit_code'] as String,
            price: Money(row.data['price_minor'] as int),
            availableQuantity: Quantity(row.data['quantity_milli'] as int),
          ),
        )
        .toList(growable: false);
    final last = pageRows.isEmpty ? null : pageRows.last.data;
    return SaleProductPickerPage(
      items: items,
      hasMore: hasMore,
      nextCursor: hasMore && last != null
          ? SaleProductPickerCursor(
              normalizedName: last['normalized_name'] as String,
              productId: last['id'] as int,
              unitCode: last['unit_code'] as String,
            )
          : null,
    );
  }

  Future<CustomerAccountSummary?> fetchCustomerAccount(int customerId) async {
    final customer =
        await (db.select(db.catalogParties)
              ..where((t) => t.id.equals(customerId) & t.active.equals(true)))
            .getSingleOrNull();
    if (customer == null ||
        (customer.kind != 'customer' && customer.kind != 'both')) {
      return null;
    }
    final balance = await (db.select(
      db.partyBalances,
    )..where((t) => t.partyId.equals(customerId))).getSingleOrNull();
    return CustomerAccountSummary(
      customerId: customerId,
      amountOwed: Money(balance?.receivableMinor ?? 0),
      credit: Money(balance?.creditMinor ?? 0),
    );
  }

  Future<CustomerStatementPage> fetchCustomerStatement({
    required int customerId,
    CustomerStatementCursor? cursor,
    int? fromEffectiveAtEpoch,
    int? toEffectiveAtEpoch,
    int limit = 20,
  }) async {
    _validateLimit(limit);
    final customer = await fetchCustomerAccount(customerId);
    if (customer == null) throw const ValidationFailure('customer_unavailable');
    if (fromEffectiveAtEpoch != null &&
        toEffectiveAtEpoch != null &&
        fromEffectiveAtEpoch > toEffectiveAtEpoch) {
      throw const ValidationFailure('statement_range_invalid');
    }
    final closing = await _balanceAt(customerId, toEffectiveAtEpoch);
    final conditions = <String>['e.party_id = ?'];
    final variables = <Variable<Object>>[Variable.withInt(customerId)];
    if (fromEffectiveAtEpoch != null) {
      conditions.add('e.effective_at_epoch >= ?');
      variables.add(Variable.withInt(fromEffectiveAtEpoch));
    }
    if (toEffectiveAtEpoch != null) {
      conditions.add('e.effective_at_epoch <= ?');
      variables.add(Variable.withInt(toEffectiveAtEpoch));
    }
    if (cursor != null) {
      conditions.add(
        '(e.effective_at_epoch, e.posting_sequence, e.id) < (?, ?, ?)',
      );
      variables.addAll([
        Variable.withInt(cursor.effectiveAtEpoch),
        Variable.withInt(cursor.postingSequence),
        Variable.withInt(cursor.id),
      ]);
    }
    variables.add(Variable.withInt(limit + 1));
    final rows = await db
        .customSelect(
          '''
      SELECT e.id, e.document_id, d.external_id, e.entry_kind,
             d.business_date, d.net_total_minor,
             e.receivable_delta_minor, e.credit_delta_minor,
             e.effective_at_epoch, e.posting_sequence
      FROM customer_entries e
      JOIN financial_documents d ON d.id = e.document_id
      WHERE ${conditions.join(' AND ')}
      ORDER BY e.effective_at_epoch DESC, e.posting_sequence DESC, e.id DESC
      LIMIT ?;
      ''',
          variables: variables,
          readsFrom: {db.customerEntries, db.financialDocuments},
        )
        .get();
    final hasMore = rows.length > limit;
    final pageRows = hasMore ? rows.take(limit).toList() : rows;
    var owedAfter = closing.$1;
    var creditAfter = closing.$2;
    final items = <CustomerStatementEntry>[];
    for (final row in pageRows) {
      final data = row.data;
      final receivableDelta = data['receivable_delta_minor'] as int;
      final creditDelta = data['credit_delta_minor'] as int;
      items.add(
        CustomerStatementEntry(
          id: data['id'] as int,
          documentId: data['document_id'] as int,
          externalId: data['external_id'] as String,
          kind: data['entry_kind'] as String,
          businessDate: data['business_date'] as int,
          amount: Money(data['net_total_minor'] as int),
          amountOwedChange: Money(receivableDelta),
          creditChange: Money(creditDelta),
          amountOwedAfter: Money(owedAfter),
          creditAfter: Money(creditAfter),
        ),
      );
      owedAfter -= receivableDelta;
      creditAfter -= creditDelta;
    }
    final opening = await _balanceBefore(customerId, fromEffectiveAtEpoch);
    final last = items.isEmpty ? null : pageRows.last.data;
    return CustomerStatementPage(
      items: items,
      hasMore: hasMore,
      nextCursor: hasMore && last != null
          ? CustomerStatementCursor(
              effectiveAtEpoch: last['effective_at_epoch'] as int,
              postingSequence: last['posting_sequence'] as int,
              id: last['id'] as int,
            )
          : null,
      openingAmountOwed: Money(opening.$1),
      openingCredit: Money(opening.$2),
      closingAmountOwed: Money(closing.$1),
      closingCredit: Money(closing.$2),
    );
  }

  Future<CurrentCash> fetchCurrentCash({String cashboxCode = 'main'}) async {
    final row = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(cashboxCode))).getSingleOrNull();
    return CurrentCash(
      cashboxCode: cashboxCode,
      balance: Money(row?.balanceMinor ?? 0),
    );
  }

  Future<SaleDetail?> fetchSaleDetail(int documentId) async {
    final document =
        await (db.select(db.financialDocuments)..where(
              (t) => t.id.equals(documentId) & t.documentType.equals('sale'),
            ))
            .getSingleOrNull();
    if (document == null) return null;
    final rows =
        await (db.select(db.saleLines)
              ..where((t) => t.documentId.equals(documentId))
              ..orderBy([(t) => OrderingTerm.asc(t.lineNumber)]))
            .get();
    final total = Money(document.netTotalMinor);
    final paid = Money(document.paidTotalMinor);
    final due = total.compareTo(paid) > 0 ? total - paid : Money.zero;
    return SaleDetail(
      documentId: documentId,
      customerId: document.customerId,
      businessDate: document.businessDate,
      total: total,
      paid: paid,
      amountDue: due,
      lines: rows
          .map(
            (row) => SaleDetailLine(
              productId: row.productId,
              unitCode: row.unitCode,
              quantity: Quantity(row.quantityMilli),
              unitPrice: Money(row.unitPriceMinor),
              lineTotal: Money(row.netAmountMinor),
            ),
          )
          .toList(growable: false),
    );
  }

  Future<SalesTotals> fetchSalesTotals({
    int? fromEffectiveAtEpoch,
    int? toEffectiveAtEpoch,
  }) async {
    final conditions = <String>["d.document_type IN ('sale', 'sale_return')"];
    final variables = <Variable<Object>>[];
    if (fromEffectiveAtEpoch != null) {
      conditions.add('d.effective_at_epoch >= ?');
      variables.add(Variable.withInt(fromEffectiveAtEpoch));
    }
    if (toEffectiveAtEpoch != null) {
      conditions.add('d.effective_at_epoch <= ?');
      variables.add(Variable.withInt(toEffectiveAtEpoch));
    }
    final row = await db
        .customSelect(
          '''
      SELECT COALESCE(SUM(CASE WHEN d.document_type = 'sale'
                              THEN d.net_total_minor ELSE -d.net_total_minor END), 0) AS sales,
             COALESCE(SUM(CASE WHEN d.document_type = 'sale'
                              THEN COALESCE(c.amount, 0) ELSE COALESCE(c.amount, 0) END), 0) AS collected,
             COALESCE(SUM(CASE WHEN d.document_type = 'sale'
                              THEN COALESCE(l.cost, 0) ELSE -COALESCE(r.cost, 0) END), 0) AS cost
      FROM financial_documents d
      LEFT JOIN (
        SELECT document_id, SUM(delta_minor) AS amount
        FROM cash_entries WHERE entry_kind IN ('sale_receipt', 'customer_return_cash_refund')
        GROUP BY document_id
      ) c ON c.document_id = d.id
      LEFT JOIN (
        SELECT document_id, SUM(cost_of_goods_sold_minor) AS cost
        FROM sale_lines GROUP BY document_id
      ) l ON l.document_id = d.id
      LEFT JOIN (
        SELECT document_id, SUM(reversed_cost_minor) AS cost
        FROM sale_return_lines GROUP BY document_id
      ) r ON r.document_id = d.id
      WHERE ${conditions.join(' AND ')};
      ''',
          variables: variables,
          readsFrom: {
            db.financialDocuments,
            db.cashEntries,
            db.saleLines,
            db.saleReturnLines,
          },
        )
        .getSingle();
    final sales = row.data['sales'] as int;
    final cost = row.data['cost'] as int;
    return SalesTotals(
      sales: Money(sales),
      collected: Money(row.data['collected'] as int),
      grossProfit: Money(sales - cost),
    );
  }

  Future<(int, int)> _balanceAt(int customerId, int? toEpoch) async {
    final where = ['party_id = ?'];
    final vars = <Variable<Object>>[Variable.withInt(customerId)];
    if (toEpoch != null) {
      where.add('effective_at_epoch <= ?');
      vars.add(Variable.withInt(toEpoch));
    }
    final row = await db
        .customSelect(
          'SELECT COALESCE(SUM(receivable_delta_minor), 0) AS owed, COALESCE(SUM(credit_delta_minor), 0) AS credit FROM customer_entries WHERE ${where.join(' AND ')}',
          variables: vars,
          readsFrom: {db.customerEntries},
        )
        .getSingle();
    return (row.data['owed'] as int, row.data['credit'] as int);
  }

  Future<(int, int)> _balanceBefore(int customerId, int? fromEpoch) async {
    if (fromEpoch == null) return (0, 0);
    final row = await db
        .customSelect(
          'SELECT COALESCE(SUM(receivable_delta_minor), 0) AS owed, COALESCE(SUM(credit_delta_minor), 0) AS credit FROM customer_entries WHERE party_id = ? AND effective_at_epoch < ?',
          variables: [
            Variable.withInt(customerId),
            Variable.withInt(fromEpoch),
          ],
          readsFrom: {db.customerEntries},
        )
        .getSingle();
    return (row.data['owed'] as int, row.data['credit'] as int);
  }

  Future<int?> _defaultLocationId() async =>
      (await (db.select(db.catalogStockLocations)
                ..where((t) => t.isDefault.equals(true) & t.active.equals(true))
                ..limit(1))
              .getSingleOrNull())
          ?.id;

  static void _validateLimit(int limit) {
    if (limit < 1 || limit > 200) {
      throw const ValidationFailure('page_limit_invalid');
    }
  }
}
