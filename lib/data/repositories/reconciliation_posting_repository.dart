import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../../core/money/moving_weighted_average.dart';
import '../database/app_database.dart' hide StockReconciliationLine;
import 'reconciliation_contracts.dart';

/// Atomic stock/cash snapshot and confirmation boundary.
///
/// Saving a reconciliation never changes a projection. Confirmation re-reads
/// the projection and fails closed on stale state or unresolved variance
/// policy. This keeps the one-screen workflow simple without inventing a
/// shortage account, surplus cost or responsible party.
final class ReconciliationPostingRepository {
  ReconciliationPostingRepository(this.db);

  final AppDatabase db;

  Future<StockReconciliationResult> saveStockReconciliation(
    StockReconciliationCommand command,
  ) async {
    _validateStockCommand(command);
    final payload = _stockPayload(command);
    return db.transaction(() async {
      final existing = await _findExisting(command.operationId, payload);
      if (existing != null) return _readStockResult(existing, true);
      final location = await _location(command.locationId);
      final productIds = command.lines.map((line) => line.productId).toSet();
      final products = await (db.select(
        db.catalogProducts,
      )..where((t) => t.id.isIn(productIds) & t.active.equals(true))).get();
      if (products.length != productIds.length) {
        throw const ValidationFailure('reconciliation_product_unavailable');
      }
      final stock = await _stockRows(productIds, location.id);
      await _insertReceipt(
        operationId: command.operationId,
        payload: payload,
        count: command.lines.length,
        epoch: command.postedAtEpoch,
        resultCode: 'stock_reconciliation',
      );
      final sequence = await _nextSequence();
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'stock-reconciliation:${command.operationId.trim()}',
              operationId: command.operationId.trim(),
              documentType: 'stock_reconciliation',
              locationId: Value(location.id),
              currencyCode: command.currencyCode.trim().toUpperCase(),
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: 0,
              discountTotalMinor: 0,
              netTotalMinor: 0,
              paidTotalMinor: 0,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
            ),
          );
      for (var index = 0; index < command.lines.length; index++) {
        final input = command.lines[index];
        final current =
            stock[input.productId] ??
            (quantityMilli: 0, carryingMinor: 0, sourceSequence: 0);
        final variance = input.actualQuantity == null
            ? null
            : input.actualQuantity!.milliUnits - current.quantityMilli;
        await db
            .into(db.stockReconciliationLines)
            .insert(
              StockReconciliationLinesCompanion.insert(
                documentId: documentId,
                lineNumber: index + 1,
                productId: input.productId,
                locationId: location.id,
                unitCode: products
                    .singleWhere((product) => product.id == input.productId)
                    .baseUnitCode,
                expectedQuantityMilli: current.quantityMilli,
                actualQuantityMilli: Value(input.actualQuantity?.milliUnits),
                varianceQuantityMilli: Value(variance),
                expectedCarryingValueMinor: current.carryingMinor,
                expectedSourceSequence: current.sourceSequence,
                status: input.actualQuantity == null ? 'uncounted' : 'counted',
              ),
            );
      }
      await _insertSummary(
        externalId: 'stock-reconciliation:${command.operationId.trim()}',
        documentType: 'stock_reconciliation',
        partyId: null,
        totalMinor: 0,
        businessDate: command.businessDate,
        effectiveAtEpoch: command.effectiveAtEpoch,
        sequence: sequence,
        status: 'review',
      );
      await _commitReceipt(
        command.operationId,
        command.postedAtEpoch,
        documentId,
      );
      return _readStockResult(documentId, false);
    });
  }

  Future<StockReconciliationResult> confirmStockReconciliation(
    StockReconciliationConfirmation command,
  ) async {
    _validateConfirmation(command.operationId, command.documentId);
    final payload = 'stock-confirm:${command.documentId}';
    return db.transaction(() async {
      final existing = await _findExisting(command.operationId, payload);
      if (existing != null) return _readStockResult(existing, true);
      final document = await (db.select(
        db.financialDocuments,
      )..where((t) => t.id.equals(command.documentId))).getSingleOrNull();
      if (document == null || document.documentType != 'stock_reconciliation') {
        throw const ValidationFailure('reconciliation_not_found');
      }
      final lines =
          await (db.select(db.stockReconciliationLines)
                ..where((t) => t.documentId.equals(command.documentId))
                ..orderBy([(t) => OrderingTerm.asc(t.lineNumber)]))
              .get();
      if (lines.isEmpty ||
          lines.any((line) => line.actualQuantityMilli == null)) {
        throw const ValidationFailure('reconciliation_incomplete');
      }
      final locationId = document.locationId;
      if (locationId == null) {
        throw const DatabaseFailure('reconciliation_location_missing');
      }
      final current = await _stockRows(
        lines.map((line) => line.productId).toSet(),
        locationId,
      );
      for (final line in lines) {
        final now =
            current[line.productId] ??
            (quantityMilli: 0, carryingMinor: 0, sourceSequence: 0);
        if (now.quantityMilli != line.expectedQuantityMilli ||
            now.carryingMinor != line.expectedCarryingValueMinor ||
            now.sourceSequence != line.expectedSourceSequence) {
          throw const ReconciliationStaleFailure();
        }
      }
      final shortages = lines.where((line) => line.varianceQuantityMilli! < 0);
      final surpluses = lines.where((line) => line.varianceQuantityMilli! > 0);
      if (surpluses.isNotEmpty) {
        throw const ReconciliationPolicyFailure(
          'stock_surplus_valuation_gated',
        );
      }
      if (shortages.isNotEmpty) {
        for (final line in shortages) {
          _shortageCarryingValue(
            quantityMilli: line.expectedQuantityMilli,
            carryingMinor: line.expectedCarryingValueMinor,
            shortageMilli: -line.varianceQuantityMilli!,
          );
        }
        throw const ReconciliationPolicyFailure(
          'stock_shortage_adjustment_policy_gated',
        );
      }
      await _insertReceipt(
        operationId: command.operationId,
        payload: payload,
        count: lines.length,
        epoch: command.postedAtEpoch,
        resultCode: 'stock_reconciliation_confirmed',
      );
      await (db.update(
        db.stockReconciliationLines,
      )..where((t) => t.documentId.equals(command.documentId))).write(
        const StockReconciliationLinesCompanion(status: Value('confirmed')),
      );
      await _setSummaryStatus(command.documentId, 'confirmed');
      await _commitReceipt(
        command.operationId,
        command.postedAtEpoch,
        command.documentId,
      );
      return _readStockResult(command.documentId, false);
    });
  }

  Future<CashReconciliationResult> saveCashReconciliation(
    CashReconciliationCommand command,
  ) async {
    _validateCashCommand(command);
    final payload = _cashPayload(command);
    return db.transaction(() async {
      final existing = await _findExisting(command.operationId, payload);
      if (existing != null) return _readCashResult(existing, true);
      final cashbox = command.cashboxCode.trim();
      final current = await _cashRow(cashbox);
      final variance = command.actualBalance.minorUnits - current.balanceMinor;
      await _insertReceipt(
        operationId: command.operationId,
        payload: payload,
        count: 1,
        epoch: command.postedAtEpoch,
        resultCode: 'cash_reconciliation',
      );
      final sequence = await _nextSequence();
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'cash-reconciliation:${command.operationId.trim()}',
              operationId: command.operationId.trim(),
              documentType: 'cash_reconciliation',
              cashboxCode: Value(cashbox),
              currencyCode: command.currencyCode.trim().toUpperCase(),
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: 0,
              discountTotalMinor: 0,
              netTotalMinor: 0,
              paidTotalMinor: 0,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
            ),
          );
      await db
          .into(db.cashReconciliations)
          .insert(
            CashReconciliationsCompanion.insert(
              documentId: documentId,
              cashboxCode: cashbox,
              expectedBalanceMinor: current.balanceMinor,
              actualBalanceMinor: command.actualBalance.minorUnits,
              varianceMinor: variance,
              expectedSourceSequence: current.sourceSequence,
              status: 'review',
            ),
          );
      await _insertSummary(
        externalId: 'cash-reconciliation:${command.operationId.trim()}',
        documentType: 'cash_reconciliation',
        partyId: null,
        totalMinor: variance.abs(),
        businessDate: command.businessDate,
        effectiveAtEpoch: command.effectiveAtEpoch,
        sequence: sequence,
        status: 'review',
      );
      await _commitReceipt(
        command.operationId,
        command.postedAtEpoch,
        documentId,
      );
      return _readCashResult(documentId, false);
    });
  }

  Future<CashReconciliationResult> confirmCashReconciliation(
    CashReconciliationConfirmation command,
  ) async {
    _validateConfirmation(command.operationId, command.documentId);
    final payload = 'cash-confirm:${command.documentId}';
    return db.transaction(() async {
      final existing = await _findExisting(command.operationId, payload);
      if (existing != null) return _readCashResult(existing, true);
      final snapshot =
          await (db.select(db.cashReconciliations)
                ..where((t) => t.documentId.equals(command.documentId)))
              .getSingleOrNull();
      if (snapshot == null) {
        throw const ValidationFailure('reconciliation_not_found');
      }
      final current = await _cashRow(snapshot.cashboxCode);
      if (current.sourceSequence != snapshot.expectedSourceSequence ||
          current.balanceMinor != snapshot.expectedBalanceMinor) {
        throw const ReconciliationStaleFailure();
      }
      if (snapshot.varianceMinor != 0) {
        throw const ReconciliationPolicyFailure('cash_adjustment_policy_gated');
      }
      await _insertReceipt(
        operationId: command.operationId,
        payload: payload,
        count: 1,
        epoch: command.postedAtEpoch,
        resultCode: 'cash_reconciliation_confirmed',
      );
      await (db.update(
        db.cashReconciliations,
      )..where((t) => t.documentId.equals(command.documentId))).write(
        const CashReconciliationsCompanion(status: Value('confirmed')),
      );
      await _setSummaryStatus(command.documentId, 'confirmed');
      await _commitReceipt(
        command.operationId,
        command.postedAtEpoch,
        command.documentId,
      );
      return _readCashResult(command.documentId, false);
    });
  }

  Future<StockReconciliationResult> _readStockResult(
    int documentId,
    bool wasExisting,
  ) async {
    final lines =
        await (db.select(db.stockReconciliationLines)
              ..where((t) => t.documentId.equals(documentId))
              ..orderBy([(t) => OrderingTerm.asc(t.lineNumber)]))
            .get();
    final document = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(documentId))).getSingleOrNull();
    if (document == null) {
      throw const DatabaseFailure('operation_result_missing');
    }
    final summary =
        await (db.select(db.documentSummaries)
              ..where((t) => t.externalId.equals(document.externalId)))
            .getSingleOrNull();
    return StockReconciliationResult(
      operationId: document.operationId,
      documentId: documentId,
      status: summary?.status ?? 'review',
      wasExisting: wasExisting,
      lines: [
        for (final line in lines)
          StockReconciliationLine(
            productId: line.productId,
            unitCode: line.unitCode,
            expectedQuantity: Quantity(line.expectedQuantityMilli),
            actualQuantity: line.actualQuantityMilli == null
                ? null
                : Quantity(line.actualQuantityMilli!),
            varianceQuantity: line.varianceQuantityMilli == null
                ? null
                : Quantity(line.varianceQuantityMilli!),
            requiresPolicyApproval:
                line.varianceQuantityMilli != null &&
                line.varianceQuantityMilli != 0,
          ),
      ],
    );
  }

  Future<CashReconciliationResult> _readCashResult(
    int documentId,
    bool wasExisting,
  ) async {
    final row = await (db.select(
      db.cashReconciliations,
    )..where((t) => t.documentId.equals(documentId))).getSingleOrNull();
    final document = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(documentId))).getSingleOrNull();
    if (row == null || document == null) {
      throw const DatabaseFailure('operation_result_missing');
    }
    return CashReconciliationResult(
      operationId: document.operationId,
      documentId: documentId,
      expectedBalance: Money(row.expectedBalanceMinor),
      actualBalance: Money(row.actualBalanceMinor),
      variance: Money(row.varianceMinor),
      status: row.status,
      wasExisting: wasExisting,
    );
  }

  Future<CatalogStockLocation> _location(int id) async {
    final row = await (db.select(
      db.catalogStockLocations,
    )..where((t) => t.id.equals(id) & t.active.equals(true))).getSingleOrNull();
    if (row == null) throw const ValidationFailure('location_unavailable');
    return row;
  }

  Future<Map<int, ({int quantityMilli, int carryingMinor, int sourceSequence})>>
  _stockRows(Set<int> productIds, int locationId) async {
    final rows =
        await (db.select(db.stockBalances)..where(
              (t) =>
                  t.productId.isIn(productIds) &
                  t.locationId.equals(locationId),
            ))
            .get();
    return {
      for (final row in rows)
        row.productId: (
          quantityMilli: row.quantityMilli,
          carryingMinor: row.carryingCostMinor,
          sourceSequence: row.sourceSequence,
        ),
    };
  }

  Future<({int balanceMinor, int sourceSequence})> _cashRow(String code) async {
    if (code.isEmpty) throw const ValidationFailure('cashbox_invalid');
    final row = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(code))).getSingleOrNull();
    return (
      balanceMinor: row?.balanceMinor ?? 0,
      sourceSequence: row?.sourceSequence ?? 0,
    );
  }

  Future<void> _insertSummary({
    required String externalId,
    required String documentType,
    required int? partyId,
    required int totalMinor,
    required int businessDate,
    required int effectiveAtEpoch,
    required int sequence,
    required String status,
  }) async {
    await db
        .into(db.documentSummaries)
        .insert(
          DocumentSummariesCompanion.insert(
            externalId: externalId,
            documentType: documentType,
            businessDate: businessDate,
            effectiveAtEpoch: effectiveAtEpoch,
            postingSequence: sequence,
            partyId: Value(partyId),
            totalMinor: totalMinor,
            status: status,
          ),
        );
  }

  Future<void> _setSummaryStatus(int documentId, String status) async {
    final document = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(documentId))).getSingle();
    await (db.update(db.documentSummaries)
          ..where((t) => t.externalId.equals(document.externalId)))
        .write(DocumentSummariesCompanion(status: Value(status)));
  }

  Future<int?> _findExisting(String operationId, String payload) async {
    final row =
        await (db.select(db.operationReceipts)
              ..where((t) => t.operationId.equals(operationId.trim())))
            .getSingleOrNull();
    if (row == null) return null;
    if (row.payloadHash != payload ||
        row.status != 'committed' ||
        row.resultDocumentId == null) {
      throw IdempotencyConflictFailure(operationId.trim());
    }
    return row.resultDocumentId;
  }

  Future<void> _insertReceipt({
    required String operationId,
    required String payload,
    required int count,
    required int epoch,
    required String resultCode,
  }) async {
    await db
        .into(db.operationReceipts)
        .insert(
          OperationReceiptsCompanion.insert(
            operationId: operationId.trim(),
            payloadHash: payload,
            resultCode: resultCode,
            resultCount: count,
            status: 'pending',
            createdAtEpoch: epoch,
          ),
        );
  }

  Future<void> _commitReceipt(
    String operationId,
    int epoch,
    int documentId,
  ) async {
    await (db.update(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId.trim()))).write(
      OperationReceiptsCompanion(
        status: const Value('committed'),
        committedAtEpoch: Value(epoch),
        resultDocumentId: Value(documentId),
      ),
    );
  }

  Future<int> _nextSequence() async {
    final row = await db
        .customSelect(
          'SELECT COALESCE(MAX(posting_sequence), 0) + 1 AS next_sequence '
          'FROM financial_documents',
          readsFrom: {db.financialDocuments},
        )
        .getSingle();
    return row.read<int>('next_sequence');
  }

  static int _shortageCarryingValue({
    required int quantityMilli,
    required int carryingMinor,
    required int shortageMilli,
  }) {
    if (shortageMilli <= 0 || shortageMilli > quantityMilli) {
      throw const ValidationFailure('shortage_quantity_invalid');
    }
    return MwaCostPool(
      quantity: Quantity(quantityMilli),
      carryingValue: Money(carryingMinor),
    ).issue(Quantity(shortageMilli)).releasedCost.minorUnits;
  }

  static void _validateStockCommand(StockReconciliationCommand command) {
    if (command.operationId.trim().isEmpty ||
        command.lines.isEmpty ||
        command.currencyCode.trim().isEmpty) {
      throw const ValidationFailure('reconciliation_identity_required');
    }
    final ids = <int>{};
    for (final line in command.lines) {
      if (!ids.add(line.productId) ||
          (line.actualQuantity?.isNegative ?? false)) {
        throw const ValidationFailure('reconciliation_line_invalid');
      }
    }
  }

  static void _validateCashCommand(CashReconciliationCommand command) {
    if (command.operationId.trim().isEmpty ||
        command.cashboxCode.trim().isEmpty ||
        command.currencyCode.trim().isEmpty ||
        command.actualBalance.isNegative) {
      throw const ValidationFailure('cash_reconciliation_invalid');
    }
  }

  static void _validateConfirmation(String operationId, int documentId) {
    if (operationId.trim().isEmpty || documentId <= 0) {
      throw const ValidationFailure('reconciliation_confirmation_invalid');
    }
  }

  static String _stockPayload(StockReconciliationCommand command) => [
    'stock_reconciliation',
    command.locationId,
    command.currencyCode.trim().toUpperCase(),
    command.businessDate,
    command.effectiveAtEpoch,
    command.postedAtEpoch,
    for (final line in command.lines)
      '${line.productId}:${line.actualQuantity?.milliUnits ?? 'blank'}',
  ].join('|');

  static String _cashPayload(CashReconciliationCommand command) => [
    'cash_reconciliation',
    command.cashboxCode.trim(),
    command.actualBalance.minorUnits,
    command.currencyCode.trim().toUpperCase(),
    command.businessDate,
    command.effectiveAtEpoch,
    command.postedAtEpoch,
  ].join('|');
}
