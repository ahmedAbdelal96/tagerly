import 'package:drift/drift.dart';

import '../../core/money/money.dart';
import '../database/app_database.dart';
import 'returns_read_contracts.dart';

/// Bounded, presentation-facing source lookup for the return flow.
final class ReturnsReadRepository {
  ReturnsReadRepository(this.db);

  final AppDatabase db;

  Future<ReturnSourcePage> searchSourceDocuments({
    required String documentType,
    int? partyId,
    String query = '',
    ReturnSourceCursor? cursor,
    int limit = 50,
  }) async {
    if (documentType != 'purchase' && documentType != 'sale') {
      throw ArgumentError.value(documentType, 'documentType');
    }
    final safeLimit = limit.clamp(1, 100);
    final normalizedQuery = query.trim();
    final rows =
        await (db.select(db.documentSummaries)
              ..where((t) {
                var predicate = t.documentType.equals(documentType);
                if (partyId != null) predicate &= t.partyId.equals(partyId);
                if (normalizedQuery.isNotEmpty) {
                  predicate &= t.externalId.contains(normalizedQuery);
                }
                if (cursor != null) {
                  predicate &=
                      t.effectiveAtEpoch.isSmallerThanValue(
                        cursor.effectiveAtEpoch,
                      ) |
                      (t.effectiveAtEpoch.equals(cursor.effectiveAtEpoch) &
                          (t.postingSequence.isSmallerThanValue(
                                cursor.postingSequence,
                              ) |
                              (t.postingSequence.equals(
                                    cursor.postingSequence,
                                  ) &
                                  t.id.isSmallerThanValue(cursor.id))));
                }
                return predicate;
              })
              ..orderBy([
                (t) => OrderingTerm.desc(t.effectiveAtEpoch),
                (t) => OrderingTerm.desc(t.postingSequence),
                (t) => OrderingTerm.desc(t.id),
              ])
              ..limit(safeLimit + 1))
            .get();
    final hasMore = rows.length > safeLimit;
    final pageRows = rows.take(safeLimit).toList();
    final next = pageRows.isEmpty || !hasMore
        ? null
        : ReturnSourceCursor(
            pageRows.last.effectiveAtEpoch,
            pageRows.last.postingSequence,
            pageRows.last.id,
          );
    return ReturnSourcePage(
      items: [
        for (final row in pageRows)
          ReturnSourceSummary(
            id: row.id,
            externalId: row.externalId,
            documentType: row.documentType,
            businessDate: row.businessDate,
            partyId: row.partyId,
            total: Money(row.totalMinor),
          ),
      ],
      nextCursor: next,
    );
  }

  Future<ReturnSourceDetail?> fetchPurchaseSourceDetail(int documentId) async {
    final document =
        await (db.select(db.documentSummaries)..where(
              (t) =>
                  t.id.equals(documentId) & t.documentType.equals('purchase'),
            ))
            .getSingleOrNull();
    if (document == null) return null;
    final lines =
        await (db.select(db.purchaseLines)
              ..where((t) => t.documentId.equals(documentId))
              ..orderBy([(t) => OrderingTerm.asc(t.lineNumber)]))
            .get();
    final prior = await _purchasePrior(
      lines.map((e) => e.sourceLineId).toSet(),
    );
    final party = document.partyId == null
        ? null
        : await (db.select(
            db.catalogParties,
          )..where((t) => t.id.equals(document.partyId!))).getSingleOrNull();
    return ReturnSourceDetail(
      document: _summary(document),
      partyName: party?.name,
      lines: [
        for (final line in lines)
          ReturnSourceLine(
            sourceLineId: line.sourceLineId,
            productId: line.productId,
            unitCode: line.unitCode,
            originalUnitPrice: Money(line.unitPriceMinor),
            originalDiscount: Money(line.discountMinor),
            originalNet: Money(line.netAmountMinor),
            sourceQuantity: Quantity(line.quantityMilli),
            remainingQuantity: Quantity(
              line.quantityMilli - (prior[line.sourceLineId]?.paid ?? 0),
            ),
            remainingBonus: Quantity(
              line.bonusQuantityMilli - (prior[line.sourceLineId]?.bonus ?? 0),
            ),
            sourceDocumentId: line.documentId,
          ),
      ],
    );
  }

  Future<ReturnSourceDetail?> fetchSaleSourceDetail(int documentId) async {
    final document =
        await (db.select(db.documentSummaries)..where(
              (t) => t.id.equals(documentId) & t.documentType.equals('sale'),
            ))
            .getSingleOrNull();
    if (document == null) return null;
    final lines =
        await (db.select(db.saleLines)
              ..where((t) => t.documentId.equals(documentId))
              ..orderBy([(t) => OrderingTerm.asc(t.lineNumber)]))
            .get();
    final prior = await _salePrior(lines.map((e) => e.sourceLineId).toSet());
    return ReturnSourceDetail(
      document: _summary(document),
      lines: [
        for (final line in lines)
          ReturnSourceLine(
            sourceLineId: line.sourceLineId,
            productId: line.productId,
            unitCode: line.unitCode,
            originalUnitPrice: Money(line.unitPriceMinor),
            originalDiscount: Money(line.discountMinor),
            originalNet: Money(line.netAmountMinor),
            sourceQuantity: Quantity(line.quantityMilli),
            remainingQuantity: Quantity(
              line.quantityMilli - (prior[line.sourceLineId]?.base ?? 0),
            ),
            remainingBonus: Quantity.zero,
            sourceDocumentId: line.documentId,
          ),
      ],
    );
  }

  Future<ReturnAllPage> fetchPurchaseReturnAllCandidates({
    required int supplierId,
    int? locationId,
    int limit = 100,
  }) async {
    final safeLimit = limit.clamp(1, 200);
    final rows =
        await (db.select(db.purchaseLines).join([
                innerJoin(
                  db.financialDocuments,
                  db.financialDocuments.id.equalsExp(
                    db.purchaseLines.documentId,
                  ),
                ),
              ])
              ..where(
                db.financialDocuments.documentType.equals('purchase') &
                    db.financialDocuments.supplierId.equals(supplierId),
              )
              ..orderBy([OrderingTerm.asc(db.purchaseLines.id)])
              ..limit(safeLimit))
            .get();
    final lines = rows.map((row) => row.readTable(db.purchaseLines)).toList();
    final prior = await _purchasePrior(
      lines.map((e) => e.sourceLineId).toSet(),
    );
    final counts = <int, int>{};
    for (final line in lines) {
      counts.update(line.productId, (value) => value + 1, ifAbsent: () => 1);
    }
    final stock = locationId == null
        ? <int, int>{}
        : await _stockQuantities(lines.map((e) => e.productId), locationId);
    return ReturnAllPage(
      hasMore: rows.length == safeLimit,
      items: [
        for (final line in lines)
          _purchaseCandidate(
            line,
            prior[line.sourceLineId],
            counts[line.productId]! > 1,
            stock[line.productId],
          ),
      ],
    );
  }

  Future<Map<String, ({int base, int paid, int bonus})>> _purchasePrior(
    Set<String> ids,
  ) async {
    if (ids.isEmpty) return {};
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db
        .customSelect(
          '''SELECT source_purchase_line_id AS source_id,
          COALESCE(SUM(base_quantity_milli),0) AS base,
          COALESCE(SUM(quantity_milli),0) AS paid,
          COALESCE(SUM(bonus_quantity_milli),0) AS bonus
       FROM purchase_return_lines WHERE source_purchase_line_id IN ($placeholders)
       GROUP BY source_purchase_line_id''',
          variables: [for (final id in ids) Variable.withString(id)],
          readsFrom: {db.purchaseReturnLines},
        )
        .get();
    return {
      for (final row in rows)
        row.read<String>('source_id'): (
          base: row.read<int>('base'),
          paid: row.read<int>('paid'),
          bonus: row.read<int>('bonus'),
        ),
    };
  }

  Future<Map<String, ({int base})>> _salePrior(Set<String> ids) async {
    if (ids.isEmpty) return {};
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db
        .customSelect(
          '''SELECT source_sale_line_id AS source_id,
          COALESCE(SUM(base_quantity_milli),0) AS base
       FROM sale_return_lines WHERE source_sale_line_id IN ($placeholders)
       GROUP BY source_sale_line_id''',
          variables: [for (final id in ids) Variable.withString(id)],
          readsFrom: {db.saleReturnLines},
        )
        .get();
    return {
      for (final row in rows)
        row.read<String>('source_id'): (base: row.read<int>('base')),
    };
  }

  Future<Map<int, int>> _stockQuantities(
    Iterable<int> ids,
    int locationId,
  ) async {
    final rows =
        await (db.select(db.stockBalances)..where(
              (t) => t.productId.isIn(ids) & t.locationId.equals(locationId),
            ))
            .get();
    return {for (final row in rows) row.productId: row.quantityMilli};
  }

  ReturnAllCandidate _purchaseCandidate(
    PurchaseLine line,
    ({int base, int paid, int bonus})? prior,
    bool ambiguous,
    int? stock,
  ) {
    final remainingPaid = line.quantityMilli - (prior?.paid ?? 0);
    final remainingBonus = line.bonusQuantityMilli - (prior?.bonus ?? 0);
    final availableBase = stock == null
        ? remainingPaid + remainingBonus
        : (remainingPaid + remainingBonus).clamp(0, stock);
    final proposedPaid = remainingPaid.clamp(0, availableBase);
    final proposedBonus = (availableBase - proposedPaid).clamp(
      0,
      remainingBonus,
    );
    return ReturnAllCandidate(
      sourceLineId: line.sourceLineId,
      productId: line.productId,
      unitCode: line.unitCode,
      originalUnitPrice: Money(line.unitPriceMinor),
      remainingQuantity: Quantity(remainingPaid),
      remainingBonus: Quantity(remainingBonus),
      proposedQuantity: Quantity(proposedPaid),
      proposedBonus: Quantity(proposedBonus),
      requiresSourceSelection: ambiguous,
    );
  }

  ReturnSourceSummary _summary(DocumentSummary row) => ReturnSourceSummary(
    id: row.id,
    externalId: row.externalId,
    documentType: row.documentType,
    businessDate: row.businessDate,
    partyId: row.partyId,
    total: Money(row.totalMinor),
  );
}
