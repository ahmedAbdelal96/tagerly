import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/invoice_discount.dart';
import '../../core/money/money.dart';
import '../../core/money/moving_weighted_average.dart';
import '../database/app_database.dart';
import 'report_projection_repository.dart';
import 'sale_posting_contracts.dart';

/// Atomic production boundary for sales, customer collections and their
/// customer-facing balance projections.
final class SalePostingRepository {
  SalePostingRepository(this.db);

  static const _maxSqliteInteger = 9223372036854775807;
  final AppDatabase db;

  Future<SalePreview> previewSale(SalePostingCommand command) async {
    _validateSaleCommand(command);
    final prepared = await _prepareSale(command);
    final creditApplied = command.customerCreditApplied;
    if (creditApplied.isNegative) {
      throw const ValidationFailure('customer_credit_invalid');
    }
    if (creditApplied.isPositive) {
      if (command.customerId == null) {
        throw const ValidationFailure('customer_required_for_advance');
      }
      final balance = await _customerBalance(command.customerId!);
      if (creditApplied.minorUnits > balance.creditMinor) {
        throw const ValidationFailure('customer_credit_insufficient');
      }
    }
    final settlement = command.paidAmount + creditApplied;
    final amountDue = _positiveDifference(prepared.netTotal, settlement);
    final customerCredit = _positiveDifference(settlement, prepared.netTotal);
    if (customerCredit.isPositive && command.customerId == null) {
      throw const ValidationFailure('customer_required_for_advance');
    }
    if (amountDue.isPositive && command.customerId == null) {
      throw const ValidationFailure('customer_required_for_credit');
    }
    return SalePreview(
      token: prepared.token,
      total: prepared.netTotal,
      paidAmount: command.paidAmount,
      amountDue: amountDue,
      customerCredit: customerCredit,
      customerCreditApplied: creditApplied,
      locationId: prepared.locationId,
    );
  }

  Future<SalePostingResult> postSale(SalePostingCommand command) async {
    _validateSaleCommand(command);
    final operationId = command.operationId.trim();
    final payload = _salePayload(command);
    return db.transaction(() async {
      final existing = await _findExisting(operationId, payload);
      if (existing != null) {
        return _readSaleResult(
          existing,
          operationId,
          command.paidAmount,
          command.customerCreditApplied,
        );
      }
      await _rejectBackdating(command.effectiveAtEpoch);
      final prepared = await _prepareSale(command);
      if (command.previewToken != null &&
          command.previewToken != prepared.token) {
        throw const StaleSalePreviewFailure();
      }
      final creditApplied = command.customerCreditApplied;
      if (creditApplied.isNegative) {
        throw const ValidationFailure('customer_credit_invalid');
      }
      final currentCustomer = command.customerId == null
          ? null
          : await _customerBalance(command.customerId!);
      if (creditApplied.isPositive &&
          (currentCustomer == null ||
              creditApplied.minorUnits > currentCustomer.creditMinor)) {
        throw const ValidationFailure('customer_credit_insufficient');
      }
      if (creditApplied.isPositive && command.customerId == null) {
        throw const ValidationFailure('customer_required_for_advance');
      }
      final settlement = command.paidAmount + creditApplied;
      final amountDue = _positiveDifference(prepared.netTotal, settlement);
      final customerCredit = _positiveDifference(settlement, prepared.netTotal);
      if ((amountDue.isPositive || customerCredit.isPositive) &&
          command.customerId == null) {
        throw const ValidationFailure('customer_required_for_balance');
      }
      if (prepared.netTotal.isZero) {
        throw const ValidationFailure('sale_net_zero_unsupported');
      }
      if (command.paidAmount.isPositive) {
        await _cashBalance(command.cashboxCode.trim());
      }

      await _insertReceipt(
        operationId: operationId,
        payload: payload,
        count: prepared.lines.length,
        createdAtEpoch: command.postedAtEpoch,
      );
      final sequence = await _nextPostingSequence();
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'sale:$operationId',
              operationId: operationId,
              documentType: 'sale',
              customerId: Value(command.customerId),
              locationId: Value(prepared.locationId),
              cashboxCode: Value(command.cashboxCode.trim()),
              currencyCode: command.currencyCode.trim().toUpperCase(),
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: prepared.grossTotal.minorUnits,
              discountTotalMinor: prepared.discountMinor,
              netTotalMinor: prepared.netTotal.minorUnits,
              paidTotalMinor: command.paidAmount.minorUnits,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
            ),
          );

      final pools = <int, MwaCostPool>{
        for (final entry in prepared.stockByProduct.entries)
          entry.key: MwaCostPool(
            quantity: Quantity(entry.value.quantityMilli),
            carryingValue: Money(entry.value.carryingValueMinor),
          ),
      };
      var totalCost = Money.zero;
      final productStockAfter = <int, MwaCostPool>{};
      for (final line in prepared.lines) {
        final current = pools[line.productId]!;
        final issue = current.issue(Quantity(line.baseQuantityMilli));
        pools[line.productId] = issue.remaining;
        productStockAfter[line.productId] = issue.remaining;
        totalCost = totalCost + issue.releasedCost;
        final saleLineId = await db
            .into(db.saleLines)
            .insert(
              SaleLinesCompanion.insert(
                documentId: documentId,
                lineNumber: line.index + 1,
                sourceLineId: line.sourceLineId,
                productId: line.productId,
                unitCode: line.unitCode,
                conversionNumerator: line.conversionNumerator,
                conversionDenominator: line.conversionDenominator,
                quantityMilli: line.quantity.milliUnits,
                baseQuantityMilli: line.baseQuantityMilli,
                unitPriceMinor: line.unitPrice.minorUnits,
                grossAmountMinor: line.grossAmount.minorUnits,
                discountMinor: line.discountMinor,
                netAmountMinor: line.netAmount.minorUnits,
                costOfGoodsSoldMinor: issue.releasedCost.minorUnits,
                priceListId: Value(line.priceListId),
                priceListCode: Value(line.priceListCode),
                priceListKind: Value(line.priceListKind),
                isPriceOverride: Value(line.isPriceOverride),
                currencyCode: command.currencyCode.trim().toUpperCase(),
              ),
            );
        await db
            .into(db.inventoryMovements)
            .insert(
              InventoryMovementsCompanion.insert(
                documentId: documentId,
                saleLineId: Value(saleLineId),
                sourceLineId: Value(line.sourceLineId),
                productId: line.productId,
                locationId: prepared.locationId,
                quantityDeltaMilli: -line.baseQuantityMilli,
                carryingValueDeltaMinor: -issue.releasedCost.minorUnits,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
      }
      for (final entry in productStockAfter.entries) {
        await db
            .into(db.stockBalances)
            .insertOnConflictUpdate(
              StockBalancesCompanion.insert(
                productId: entry.key,
                locationId: prepared.locationId,
                quantityMilli: entry.value.quantity.milliUnits,
                carryingCostMinor: entry.value.carryingValue.minorUnits,
                sourceSequence: sequence,
              ),
            );
      }

      if (command.customerId != null &&
          (amountDue.isPositive ||
              customerCredit.isPositive ||
              creditApplied.isPositive)) {
        await db
            .into(db.customerEntries)
            .insert(
              CustomerEntriesCompanion.insert(
                documentId: documentId,
                partyId: command.customerId!,
                receivableDeltaMinor: amountDue.minorUnits,
                creditDeltaMinor:
                    customerCredit.minorUnits - creditApplied.minorUnits,
                entryKind: 'sale',
                effectiveAtEpoch: command.effectiveAtEpoch,
                postingSequence: sequence,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateCustomerBalance(
          partyId: command.customerId!,
          receivableDelta: amountDue.minorUnits,
          creditDelta: customerCredit.minorUnits - creditApplied.minorUnits,
          sourceSequence: sequence,
        );
      }
      if (command.paidAmount.isPositive) {
        await db
            .into(db.cashEntries)
            .insert(
              CashEntriesCompanion.insert(
                documentId: documentId,
                cashboxCode: command.cashboxCode.trim(),
                deltaMinor: command.paidAmount.minorUnits,
                entryKind: 'sale_receipt',
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateCashBalance(
          cashboxCode: command.cashboxCode.trim(),
          deltaMinor: command.paidAmount.minorUnits,
          sourceSequence: sequence,
        );
      }

      final journalLines = <_JournalLine>[
        if (command.paidAmount.isPositive)
          _JournalLine('cash', command.paidAmount.minorUnits, 0),
        if (amountDue.isPositive)
          _JournalLine(
            'customer_receivable',
            amountDue.minorUnits,
            0,
            partyId: command.customerId,
          ),
        if (customerCredit.isPositive)
          _JournalLine(
            'customer_advance',
            0,
            customerCredit.minorUnits,
            partyId: command.customerId,
          ),
        if (creditApplied.isPositive)
          _JournalLine(
            'customer_advance',
            creditApplied.minorUnits,
            0,
            partyId: command.customerId,
          ),
        _JournalLine('sales_revenue', 0, prepared.netTotal.minorUnits),
        _JournalLine('cogs', totalCost.minorUnits, 0),
        _JournalLine('inventory', 0, totalCost.minorUnits),
      ];
      await _insertJournal(documentId, journalLines, command.postedAtEpoch);
      await db
          .into(db.documentSummaries)
          .insert(
            DocumentSummariesCompanion.insert(
              externalId: 'sale:$operationId',
              documentType: 'sale',
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              partyId: Value(command.customerId),
              totalMinor: prepared.netTotal.minorUnits,
              status: 'posted',
            ),
          );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return SalePostingResult(
        operationId: operationId,
        documentId: documentId,
        total: prepared.netTotal,
        costOfGoodsSold: totalCost,
        grossProfit: prepared.netTotal - totalCost,
        amountDue: amountDue,
        customerCredit: customerCredit,
        wasExisting: false,
      );
    });
  }

  Future<CustomerCollectionPreview> previewCustomerCollection({
    required int customerId,
    required Money amount,
  }) async {
    _validateCollectionAmount(amount);
    final balance = await _customerBalance(customerId);
    final settled = _minMoney(amount, Money(balance.receivableMinor));
    return CustomerCollectionPreview(
      amount: amount,
      amountOwedBefore: Money(balance.receivableMinor),
      amountOwedAfter: Money(balance.receivableMinor) - settled,
      customerCreditAfter: Money(balance.creditMinor) + (amount - settled),
    );
  }

  Future<CustomerCollectionResult> postCustomerCollection(
    CustomerCollectionCommand command,
  ) async {
    final operationId = command.operationId.trim();
    final cashbox = command.cashboxCode.trim();
    if (operationId.isEmpty || cashbox.isEmpty || command.businessDate < 0) {
      throw const ValidationFailure('collection_identity_required');
    }
    _validateCollectionAmount(command.amount);
    return db.transaction(() async {
      final payload = _collectionPayload(command);
      final existing = await _findExisting(operationId, payload);
      if (existing != null) {
        return _readCollectionResult(existing, operationId, command.amount);
      }
      await _rejectBackdating(command.effectiveAtEpoch);
      final party = await _activeCustomer(command.customerId);
      final current = await _customerBalance(party.id);
      final settled = _minMoney(command.amount, Money(current.receivableMinor));
      final advance = command.amount - settled;
      await _cashBalance(cashbox);
      await _insertReceipt(
        operationId: operationId,
        payload: payload,
        count: 1,
        createdAtEpoch: command.postedAtEpoch,
      );
      final sequence = await _nextPostingSequence();
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'customer-collection:$operationId',
              operationId: operationId,
              documentType: 'customer_collection',
              customerId: Value(party.id),
              cashboxCode: Value(cashbox),
              currencyCode: command.currencyCode.trim().toUpperCase(),
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: 0,
              discountTotalMinor: 0,
              netTotalMinor: command.amount.minorUnits,
              paidTotalMinor: command.amount.minorUnits,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
              note: Value(command.note?.trim() ?? ''),
            ),
          );
      await db
          .into(db.customerEntries)
          .insert(
            CustomerEntriesCompanion.insert(
              documentId: documentId,
              partyId: party.id,
              receivableDeltaMinor: -settled.minorUnits,
              creditDeltaMinor: advance.minorUnits,
              entryKind: 'customer_collection',
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _updateCustomerBalance(
        partyId: party.id,
        receivableDelta: -settled.minorUnits,
        creditDelta: advance.minorUnits,
        sourceSequence: sequence,
      );
      await db
          .into(db.cashEntries)
          .insert(
            CashEntriesCompanion.insert(
              documentId: documentId,
              cashboxCode: cashbox,
              deltaMinor: command.amount.minorUnits,
              entryKind: 'customer_collection',
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _updateCashBalance(
        cashboxCode: cashbox,
        deltaMinor: command.amount.minorUnits,
        sourceSequence: sequence,
      );
      await _insertJournal(documentId, [
        _JournalLine('cash', command.amount.minorUnits, 0),
        if (settled.isPositive)
          _JournalLine(
            'customer_receivable',
            0,
            settled.minorUnits,
            partyId: party.id,
          ),
        if (advance.isPositive)
          _JournalLine(
            'customer_advance',
            0,
            advance.minorUnits,
            partyId: party.id,
          ),
      ], command.postedAtEpoch);
      await db
          .into(db.documentSummaries)
          .insert(
            DocumentSummariesCompanion.insert(
              externalId: 'customer-collection:$operationId',
              documentType: 'customer_collection',
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              partyId: Value(party.id),
              totalMinor: command.amount.minorUnits,
              status: 'posted',
            ),
          );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return CustomerCollectionResult(
        operationId: operationId,
        documentId: documentId,
        amount: command.amount,
        amountApplied: settled,
        customerCredit: advance,
        wasExisting: false,
      );
    });
  }

  Future<_PreparedSale> _prepareSale(SalePostingCommand command) async {
    final location = await _resolveLocation(command.locationId);
    final priceList =
        await (db.select(db.priceLists)..where(
              (t) => t.id.equals(command.priceListId) & t.active.equals(true),
            ))
            .getSingleOrNull();
    if (priceList == null) {
      throw const ValidationFailure('price_list_not_found');
    }
    if (priceList.currencyCode != command.currencyCode.trim().toUpperCase()) {
      throw const ValidationFailure('price_currency_invalid');
    }
    PartyBalance? customerBalance;
    if (command.customerId != null) {
      await _activeCustomer(command.customerId!);
      customerBalance = await _customerBalance(command.customerId!);
    }
    final productIds = command.lines.map((line) => line.productId).toSet();
    final products = await (db.select(
      db.catalogProducts,
    )..where((t) => t.id.isIn(productIds) & t.active.equals(true))).get();
    final activeProductIds = products.map((row) => row.id).toSet();
    final units =
        await (db.select(db.productUnits)..where(
              (t) => t.productId.isIn(productIds) & t.active.equals(true),
            ))
            .get();
    final unitMap = <String, ProductUnit>{
      for (final unit in units) '${unit.productId}:${unit.unitCode}': unit,
    };
    final prices =
        await (db.select(db.priceListEntries)..where(
              (t) =>
                  t.priceListId.equals(command.priceListId) &
                  t.productId.isIn(productIds) &
                  t.active.equals(true),
            ))
            .get();
    final priceMap = <String, PriceListEntry>{
      for (final price in prices) '${price.productId}:${price.unitCode}': price,
    };
    final stockRows =
        await (db.select(db.stockBalances)..where(
              (t) =>
                  t.productId.isIn(productIds) &
                  t.locationId.equals(location.id),
            ))
            .get();
    final stockByProduct = <int, ({int quantityMilli, int carryingValueMinor})>{
      for (final row in stockRows)
        row.productId: (
          quantityMilli: row.quantityMilli,
          carryingValueMinor: row.carryingCostMinor,
        ),
    };
    final lines = <_PreparedSaleLine>[];
    for (var index = 0; index < command.lines.length; index++) {
      final input = command.lines[index];
      final sourceLineId = input.sourceLineId.trim();
      final unitCode = input.unitCode.trim();
      if (sourceLineId.isEmpty || !activeProductIds.contains(input.productId)) {
        throw const ValidationFailure('product_unavailable');
      }
      if (!input.quantity.isPositive) {
        throw const ValidationFailure('sale_quantity_invalid');
      }
      if (input.priceOverride != null && !input.priceOverride!.isPositive) {
        throw const ValidationFailure('sale_price_invalid');
      }
      final unit = unitMap['${input.productId}:$unitCode'];
      if (unit == null) throw const ValidationFailure('unit_unavailable');
      final priceEntry = priceMap['${input.productId}:$unitCode'];
      final unitPrice =
          input.priceOverride ??
          (priceEntry == null ? null : Money(priceEntry.priceMinor));
      if (unitPrice == null || !unitPrice.isPositive) {
        throw const ValidationFailure('sale_price_missing');
      }
      final baseQuantity = _convertQuantity(
        input.quantity,
        unit.conversionNumerator,
        unit.conversionDenominator,
      );
      final grossProduct =
          BigInt.from(unitPrice.minorUnits) *
          BigInt.from(input.quantity.milliUnits);
      if (grossProduct % BigInt.from(Quantity.scale) != BigInt.zero) {
        throw const ValidationFailure('line_amount_unrepresentable');
      }
      final gross = grossProduct ~/ BigInt.from(Quantity.scale);
      if (gross > BigInt.from(Money.maxMinorUnits)) {
        throw const ValidationFailure('sale_total_overflow');
      }
      lines.add(
        _PreparedSaleLine(
          index: index,
          sourceLineId: sourceLineId,
          productId: input.productId,
          unitCode: unitCode,
          quantity: input.quantity,
          baseQuantityMilli: baseQuantity,
          conversionNumerator: unit.conversionNumerator,
          conversionDenominator: unit.conversionDenominator,
          unitPrice: unitPrice,
          grossAmount: Money(gross.toInt()),
          priceListId: command.priceListId,
          priceListCode: priceList.code,
          priceListKind: priceList.kind,
          isPriceOverride: input.priceOverride != null,
        ),
      );
    }
    if (lines.isEmpty ||
        lines.map((line) => line.sourceLineId).toSet().length != lines.length) {
      throw const ValidationFailure('sale_line_identity_invalid');
    }
    final demand = <int, int>{};
    for (final line in lines) {
      demand[line.productId] = _checkedQuantityAddInt(
        demand[line.productId] ?? 0,
        line.baseQuantityMilli,
      );
    }
    for (final entry in demand.entries) {
      final available = stockByProduct[entry.key]?.quantityMilli ?? 0;
      if (entry.value > available) throw const InsufficientStockFailure();
    }
    final grossTotal = Money(
      lines.fold(
        0,
        (sum, line) => _checkedAdd(sum, line.grossAmount.minorUnits),
      ),
    );
    final discountMinor = _discountAmount(
      command.discount,
      grossTotal.minorUnits,
    );
    final discounts = _allocateDiscounts(lines, discountMinor);
    for (final line in lines) {
      line.discountMinor = discounts[line.index];
      line.netAmount = line.grossAmount - Money(line.discountMinor);
    }
    final netTotal = Money(
      lines.fold(0, (sum, line) => _checkedAdd(sum, line.netAmount.minorUnits)),
    );
    final token = [
      _salePayload(command),
      'location:${location.id}',
      'price-list:${priceList.id}:${priceList.code}:${priceList.kind}',
      if (customerBalance != null)
        'customer:${customerBalance.receivableMinor}:${customerBalance.creditMinor}',
      for (final line in lines)
        'line:${line.sourceLineId}:${line.unitPrice.minorUnits}:${line.baseQuantityMilli}:${line.discountMinor}',
      for (final entry in stockByProduct.entries)
        'stock:${entry.key}:${entry.value.quantityMilli}:${entry.value.carryingValueMinor}',
    ].join('|');
    return _PreparedSale(
      locationId: location.id,
      lines: lines,
      grossTotal: grossTotal,
      discountMinor: discountMinor,
      netTotal: netTotal,
      stockByProduct: stockByProduct,
      token: token,
    );
  }

  Future<CatalogParty> _activeCustomer(int customerId) async {
    final party =
        await (db.select(db.catalogParties)
              ..where((t) => t.id.equals(customerId) & t.active.equals(true)))
            .getSingleOrNull();
    if (party == null || (party.kind != 'customer' && party.kind != 'both')) {
      throw const ValidationFailure('customer_unavailable');
    }
    return party;
  }

  Future<CatalogStockLocation> _resolveLocation(int? locationId) async {
    final row = locationId == null
        ? await (db.select(db.catalogStockLocations)
                ..where((t) => t.isDefault.equals(true) & t.active.equals(true))
                ..limit(1))
              .getSingleOrNull()
        : await (db.select(db.catalogStockLocations)
                ..where((t) => t.id.equals(locationId) & t.active.equals(true)))
              .getSingleOrNull();
    if (row == null) throw const ValidationFailure('location_unavailable');
    return row;
  }

  Future<PartyBalance> _customerBalance(int customerId) async {
    await _activeCustomer(customerId);
    return await (db.select(
          db.partyBalances,
        )..where((t) => t.partyId.equals(customerId))).getSingleOrNull() ??
        const PartyBalance(
          partyId: 0,
          receivableMinor: 0,
          payableMinor: 0,
          creditMinor: 0,
          supplierAdvanceMinor: 0,
          sourceSequence: 0,
        );
  }

  Future<void> _updateCustomerBalance({
    required int partyId,
    required int receivableDelta,
    required int creditDelta,
    required int sourceSequence,
  }) async {
    final current = await (db.select(
      db.partyBalances,
    )..where((t) => t.partyId.equals(partyId))).getSingleOrNull();
    final receivable = _checkedAdd(
      current?.receivableMinor ?? 0,
      receivableDelta,
    );
    final credit = _checkedAdd(current?.creditMinor ?? 0, creditDelta);
    if (receivable < 0 || credit < 0) {
      throw const DatabaseFailure('customer_balance_invalid');
    }
    await db
        .into(db.partyBalances)
        .insertOnConflictUpdate(
          PartyBalancesCompanion.insert(
            partyId: Value(partyId),
            receivableMinor: Value(receivable),
            payableMinor: Value(current?.payableMinor ?? 0),
            creditMinor: Value(credit),
            supplierAdvanceMinor: Value(current?.supplierAdvanceMinor ?? 0),
            sourceSequence: sourceSequence,
          ),
        );
  }

  Future<_CashRow> _cashBalance(String cashboxCode) async {
    if (cashboxCode.isEmpty) throw const ValidationFailure('cashbox_invalid');
    final row = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(cashboxCode))).getSingleOrNull();
    return _CashRow(row?.balanceMinor ?? 0);
  }

  Future<void> _updateCashBalance({
    required String cashboxCode,
    required int deltaMinor,
    required int sourceSequence,
  }) async {
    final current = await _cashBalance(cashboxCode);
    final next = _checkedAdd(current.balanceMinor, deltaMinor);
    if (next < 0) throw const InsufficientCashFailure();
    await db
        .into(db.cashBalances)
        .insertOnConflictUpdate(
          CashBalancesCompanion.insert(
            cashboxCode: cashboxCode,
            balanceMinor: next,
            sourceSequence: sourceSequence,
          ),
        );
  }

  Future<void> _insertJournal(
    int documentId,
    List<_JournalLine> lines,
    int epoch,
  ) async {
    final debit = lines.fold(0, (sum, line) => _checkedAdd(sum, line.debit));
    final credit = lines.fold(0, (sum, line) => _checkedAdd(sum, line.credit));
    if (lines.length < 2 || debit <= 0 || debit != credit) {
      throw const DatabaseFailure('unbalanced_journal');
    }
    final entryId = await db
        .into(db.journalEntries)
        .insert(
          JournalEntriesCompanion.insert(
            documentId: documentId,
            totalDebitMinor: debit,
            totalCreditMinor: credit,
            createdAtEpoch: epoch,
          ),
        );
    for (var index = 0; index < lines.length; index++) {
      final line = lines[index];
      await db
          .into(db.journalLines)
          .insert(
            JournalLinesCompanion.insert(
              journalEntryId: entryId,
              lineNumber: index + 1,
              accountRole: line.accountRole,
              partyId: Value(line.partyId),
              debitMinor: line.debit,
              creditMinor: line.credit,
            ),
          );
    }
  }

  Future<int?> _findExisting(String operationId, String payload) async {
    final existing = await (db.select(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId))).getSingleOrNull();
    if (existing == null) return null;
    if (existing.payloadHash != payload ||
        existing.status != 'committed' ||
        existing.resultDocumentId == null) {
      throw IdempotencyConflictFailure(operationId);
    }
    return existing.resultDocumentId;
  }

  Future<void> _insertReceipt({
    required String operationId,
    required String payload,
    required int count,
    required int createdAtEpoch,
  }) async {
    await db
        .into(db.operationReceipts)
        .insert(
          OperationReceiptsCompanion.insert(
            operationId: operationId,
            payloadHash: payload,
            resultCode: 'posted_financial_operation',
            resultCount: count,
            status: 'pending',
            createdAtEpoch: createdAtEpoch,
          ),
        );
  }

  Future<void> _commitReceipt(
    String operationId,
    int epoch,
    int documentId,
  ) async {
    await ReportProjectionRepository.applyDocument(db, documentId);
    await (db.update(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId))).write(
      OperationReceiptsCompanion(
        status: const Value('committed'),
        committedAtEpoch: Value(epoch),
        resultDocumentId: Value(documentId),
      ),
    );
  }

  Future<int> _nextPostingSequence() async {
    final row = await db
        .customSelect(
          'SELECT COALESCE(MAX(posting_sequence), 0) + 1 AS next_sequence FROM financial_documents',
          readsFrom: {db.financialDocuments},
        )
        .getSingle();
    final value = row.data['next_sequence'] as int;
    if (value <= 0 || value > _maxSqliteInteger) {
      throw const ValidationFailure('posting_sequence_overflow');
    }
    return value;
  }

  Future<void> _rejectBackdating(int effectiveAtEpoch) async {
    final row = await db
        .customSelect(
          'SELECT MAX(effective_at_epoch) AS latest FROM financial_documents',
          readsFrom: {db.financialDocuments},
        )
        .getSingle();
    final latest = row.data['latest'] as int?;
    if (latest != null && effectiveAtEpoch < latest) {
      throw const ValidationFailure('backdating_unsupported');
    }
  }

  Future<SalePostingResult> _readSaleResult(
    int documentId,
    String operationId,
    Money paid,
    Money creditApplied,
  ) async {
    final document = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(documentId))).getSingleOrNull();
    if (document == null) {
      throw const DatabaseFailure('operation_result_missing');
    }
    final rows = await (db.select(
      db.saleLines,
    )..where((t) => t.documentId.equals(documentId))).get();
    final cost = Money(
      rows.fold(0, (sum, row) => _checkedAdd(sum, row.costOfGoodsSoldMinor)),
    );
    final total = Money(document.netTotalMinor);
    final settlement = paid + creditApplied;
    final due = _positiveDifference(total, settlement);
    final credit = _positiveDifference(settlement, total);
    return SalePostingResult(
      operationId: operationId,
      documentId: documentId,
      total: total,
      costOfGoodsSold: cost,
      grossProfit: total - cost,
      amountDue: due,
      customerCredit: credit,
      wasExisting: true,
    );
  }

  Future<CustomerCollectionResult> _readCollectionResult(
    int documentId,
    String operationId,
    Money amount,
  ) async {
    final row = await db
        .customSelect(
          'SELECT receivable_delta_minor, credit_delta_minor FROM customer_entries WHERE document_id = ? LIMIT 1',
          variables: [Variable.withInt(documentId)],
          readsFrom: {db.customerEntries},
        )
        .getSingleOrNull();
    if (row == null) throw const DatabaseFailure('operation_result_missing');
    final applied = Money(-(row.data['receivable_delta_minor'] as int));
    return CustomerCollectionResult(
      operationId: operationId,
      documentId: documentId,
      amount: amount,
      amountApplied: applied,
      customerCredit: Money(row.data['credit_delta_minor'] as int),
      wasExisting: true,
    );
  }

  static void _validateSaleCommand(SalePostingCommand command) {
    if (command.operationId.trim().isEmpty ||
        command.lines.isEmpty ||
        command.priceListId <= 0 ||
        command.currencyCode.trim().isEmpty ||
        command.cashboxCode.trim().isEmpty ||
        command.businessDate < 0 ||
        command.effectiveAtEpoch < 0 ||
        command.postedAtEpoch < 0) {
      throw const ValidationFailure('sale_identity_required');
    }
    if (command.paidAmount.isNegative) {
      throw const ValidationFailure('sale_paid_amount_invalid');
    }
    if (command.customerCreditApplied.isNegative) {
      throw const ValidationFailure('customer_credit_invalid');
    }
  }

  static void _validateCollectionAmount(Money amount) {
    if (!amount.isPositive) {
      throw const ValidationFailure('collection_amount_invalid');
    }
  }

  static int _discountAmount(SaleDiscount discount, int gross) {
    return switch (discount) {
      NoSaleDiscount() => 0,
      FixedSaleDiscount(:final amount) => _validateDiscount(
        amount.minorUnits,
        gross,
      ),
      PercentageSaleDiscount(:final basisPoints) => _percentageDiscount(
        basisPoints,
        gross,
      ),
    };
  }

  static int _validateDiscount(int discount, int gross) {
    if (discount < 0 || discount > gross) {
      throw const ValidationFailure('sale_discount_invalid');
    }
    return discount;
  }

  static int _percentageDiscount(int basisPoints, int gross) {
    return InvoiceDiscountMath.percentage(
      basisPoints: basisPoints,
      grossMinor: gross,
      invalidCode: 'sale_discount_invalid',
      overflowCode: 'sale_discount_overflow',
    );
  }

  static List<int> _allocateDiscounts(
    List<_PreparedSaleLine> lines,
    int discount,
  ) {
    return InvoiceDiscountMath.allocate(
      grossLines: lines.map((line) => line.grossAmount.minorUnits).toList(),
      discountMinor: discount,
      invalidCode: 'sale_discount_invalid',
    );
  }

  static int _convertQuantity(
    Quantity quantity,
    int numerator,
    int denominator,
  ) {
    final product = BigInt.from(quantity.milliUnits) * BigInt.from(numerator);
    final divisor = BigInt.from(denominator);
    if (product % divisor != BigInt.zero) {
      throw const ValidationFailure('quantity_conversion_unrepresentable');
    }
    final converted = product ~/ divisor;
    if (converted <= BigInt.zero ||
        converted > BigInt.from(Quantity.maxMilliUnits)) {
      throw const ValidationFailure('quantity_conversion_overflow');
    }
    return converted.toInt();
  }

  static int _checkedQuantityAddInt(int left, int right) {
    final value = BigInt.from(left) + BigInt.from(right);
    if (value > BigInt.from(Quantity.maxMilliUnits)) {
      throw const ValidationFailure('quantity_overflow');
    }
    return value.toInt();
  }

  static int _checkedAdd(int left, int right) {
    final value = BigInt.from(left) + BigInt.from(right);
    if (value.abs() > BigInt.from(Money.maxMinorUnits) ||
        value.abs() > BigInt.from(_maxSqliteInteger)) {
      throw const ValidationFailure('financial_overflow');
    }
    return value.toInt();
  }

  static Money _positiveDifference(Money left, Money right) =>
      left.compareTo(right) > 0 ? left - right : Money.zero;

  static Money _minMoney(Money left, Money right) =>
      left.compareTo(right) < 0 ? left : right;

  static String _salePayload(SalePostingCommand command) => [
    'sale',
    command.customerId ?? 'anonymous',
    command.priceListId,
    command.locationId ?? 'default',
    command.currencyCode.trim().toUpperCase(),
    command.cashboxCode.trim(),
    command.paidAmount.minorUnits,
    command.customerCreditApplied.minorUnits,
    switch (command.discount) {
      NoSaleDiscount() => 'none',
      FixedSaleDiscount(:final amount) => 'fixed:${amount.minorUnits}',
      PercentageSaleDiscount(:final basisPoints) => 'percent:$basisPoints',
    },
    command.businessDate,
    command.effectiveAtEpoch,
    command.postedAtEpoch,
    for (final line in command.lines)
      [
        line.sourceLineId.trim(),
        line.productId,
        line.unitCode.trim(),
        line.quantity.milliUnits,
        line.priceOverride?.minorUnits ?? 'list',
      ].join(':'),
  ].join('|');

  static String _collectionPayload(CustomerCollectionCommand command) => [
    'customer_collection',
    command.customerId,
    command.amount.minorUnits,
    command.currencyCode.trim().toUpperCase(),
    command.cashboxCode.trim(),
    command.businessDate,
    command.effectiveAtEpoch,
    command.postedAtEpoch,
    command.note?.trim() ?? '',
  ].join('|');
}

final class _PreparedSale {
  const _PreparedSale({
    required this.locationId,
    required this.lines,
    required this.grossTotal,
    required this.discountMinor,
    required this.netTotal,
    required this.stockByProduct,
    required this.token,
  });

  final int locationId;
  final List<_PreparedSaleLine> lines;
  final Money grossTotal;
  final int discountMinor;
  final Money netTotal;
  final Map<int, ({int quantityMilli, int carryingValueMinor})> stockByProduct;
  final String token;
}

final class _PreparedSaleLine {
  _PreparedSaleLine({
    required this.index,
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.quantity,
    required this.baseQuantityMilli,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.unitPrice,
    required this.grossAmount,
    required this.priceListId,
    required this.priceListCode,
    required this.priceListKind,
    required this.isPriceOverride,
  });

  final int index;
  final String sourceLineId;
  final int productId;
  final String unitCode;
  final Quantity quantity;
  final int baseQuantityMilli;
  final int conversionNumerator;
  final int conversionDenominator;
  final Money unitPrice;
  final Money grossAmount;
  final int? priceListId;
  final String? priceListCode;
  final String? priceListKind;
  final bool isPriceOverride;
  int discountMinor = 0;
  Money netAmount = Money.zero;
}

final class _JournalLine {
  const _JournalLine(this.accountRole, this.debit, this.credit, {this.partyId});

  final String accountRole;
  final int debit;
  final int credit;
  final int? partyId;
}

final class _CashRow {
  const _CashRow(this.balanceMinor);

  final int balanceMinor;
}
