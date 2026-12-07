import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../../core/money/moving_weighted_average.dart';
import '../database/app_database.dart' hide StockReconciliationLine;
import '../database/app_database.dart' as database;
import 'reconciliation_contracts.dart';
import 'report_projection_repository.dart';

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
    final payload =
        'stock-confirm:${command.documentId}:${command.postedAtEpoch}';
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
      if (lines.any((line) => line.status == 'adjusted')) {
        throw const ValidationFailure('reconciliation_already_adjusted');
      }
      final summary = await _summaryFor(document.externalId);
      if (summary != null && summary.status != 'review') {
        throw const ValidationFailure('reconciliation_already_confirmed');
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
      final plans = await _prepareStockAdjustments(lines);
      await _insertReceipt(
        operationId: command.operationId,
        payload: payload,
        count: lines.length,
        epoch: command.postedAtEpoch,
        resultCode: 'stock_reconciliation_confirmed',
      );
      if (plans.isEmpty) {
        await (db.update(
          db.stockReconciliationLines,
        )..where((t) => t.documentId.equals(command.documentId))).write(
          const StockReconciliationLinesCompanion(status: Value('confirmed')),
        );
        await _setSummaryStatus(command.documentId, 'confirmed');
      } else {
        await _postStockAdjustments(
          command: command,
          document: document,
          current: current,
          plans: plans,
        );
      }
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
    final payload =
        'cash-confirm:${command.documentId}:${command.postedAtEpoch}';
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
      if (snapshot.status != 'review') {
        throw const ValidationFailure('reconciliation_already_confirmed');
      }
      final current = await _cashRow(snapshot.cashboxCode);
      if (current.sourceSequence != snapshot.expectedSourceSequence ||
          current.balanceMinor != snapshot.expectedBalanceMinor) {
        throw const ReconciliationStaleFailure();
      }
      await _insertReceipt(
        operationId: command.operationId,
        payload: payload,
        count: 1,
        epoch: command.postedAtEpoch,
        resultCode: 'cash_reconciliation_confirmed',
      );
      if (snapshot.varianceMinor == 0) {
        await (db.update(
          db.cashReconciliations,
        )..where((t) => t.documentId.equals(command.documentId))).write(
          const CashReconciliationsCompanion(status: Value('confirmed')),
        );
        await _setSummaryStatus(command.documentId, 'confirmed');
      } else {
        await _postCashAdjustment(command: command, snapshot: snapshot);
      }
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
    final status = summary?.status ?? 'review';
    var canConfirm =
        status == 'review' &&
        lines.isNotEmpty &&
        lines.every((line) => line.actualQuantityMilli != null);
    String? blockedReason;
    if (canConfirm) {
      try {
        await _prepareStockAdjustments(lines);
      } on AppFailure catch (failure) {
        canConfirm = false;
        blockedReason = failure.code;
      }
    } else if (status == 'review') {
      blockedReason = 'reconciliation_incomplete';
    }
    return StockReconciliationResult(
      operationId: document.operationId,
      documentId: documentId,
      status: status,
      canConfirm: canConfirm,
      confirmationBlockedReason: blockedReason,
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
            status: _lineStatus(line),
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
    final canConfirm = row.status == 'review';
    return CashReconciliationResult(
      operationId: document.operationId,
      documentId: documentId,
      expectedBalance: Money(row.expectedBalanceMinor),
      actualBalance: Money(row.actualBalanceMinor),
      variance: Money(row.varianceMinor),
      status: row.status,
      wasExisting: wasExisting,
      canConfirm: canConfirm,
      confirmationBlockedReason: canConfirm
          ? null
          : 'reconciliation_already_confirmed',
    );
  }

  Future<DocumentSummary?> _summaryFor(String externalId) {
    return (db.select(
      db.documentSummaries,
    )..where((t) => t.externalId.equals(externalId))).getSingleOrNull();
  }

  Future<List<_StockAdjustmentPlan>> _prepareStockAdjustments(
    List<database.StockReconciliationLine> lines,
  ) async {
    if (lines.any((line) => line.actualQuantityMilli == null)) {
      throw const ValidationFailure('reconciliation_incomplete');
    }
    if (lines.any((line) => line.varianceQuantityMilli == null)) {
      throw const DatabaseFailure('reconciliation_variance_missing');
    }
    final surplusIds = lines
        .where((line) => line.varianceQuantityMilli! > 0)
        .map((line) => line.productId)
        .toSet();
    final acquisitionCosts = await _latestAcquisitionCosts(surplusIds);
    final plans = <_StockAdjustmentPlan>[];
    for (final line in lines) {
      final actual = line.actualQuantityMilli!;
      final variance = actual - line.expectedQuantityMilli;
      if (line.varianceQuantityMilli != variance) {
        throw const DatabaseFailure('reconciliation_variance_corrupt');
      }
      if (variance == 0) continue;
      if (variance < 0) {
        if (line.expectedQuantityMilli > 0 &&
            line.expectedSourceSequence <= 0) {
          throw const ReconciliationPolicyFailure(
            'stock_shortage_cost_unavailable',
          );
        }
        final value = _shortageCarryingValue(
          quantityMilli: line.expectedQuantityMilli,
          carryingMinor: line.expectedCarryingValueMinor,
          shortageMilli: -variance,
        );
        plans.add(
          _StockAdjustmentPlan(
            lineId: line.id,
            productId: line.productId,
            varianceMilli: variance,
            valueMinor: value,
            valuationSource: 'mwa_snapshot',
          ),
        );
      } else {
        final cost = acquisitionCosts[line.productId];
        if (cost == null) {
          throw const ReconciliationPolicyFailure(
            'stock_surplus_cost_unavailable',
          );
        }
        final value = cost.valueFor(variance);
        plans.add(
          _StockAdjustmentPlan(
            lineId: line.id,
            productId: line.productId,
            varianceMilli: variance,
            valueMinor: value,
            valuationSource: cost.source,
            valuationSourceEventId: cost.sourceEventId,
          ),
        );
      }
    }
    return plans;
  }

  Future<Map<int, _AcquisitionCost>> _latestAcquisitionCosts(
    Set<int> productIds,
  ) async {
    if (productIds.isEmpty) return {};
    final rows = await db
        .customSelect(
          '''SELECT l.product_id, l.source_event_id, l.base_unit_price_numerator_minor,
                l.base_unit_price_denominator, e.is_commercial,
                e.reversed_at_epoch, p.net_amount_minor, p.base_quantity_milli
         FROM latest_product_purchase_prices l
         JOIN purchase_price_events e ON e.id = l.source_event_id
         LEFT JOIN purchase_lines p ON p.source_line_id = e.source_line_id
         WHERE l.product_id IN (${List.filled(productIds.length, '?').join(',')})
           AND l.is_commercial = 1
           AND l.base_unit_price_numerator_minor > 0
           AND e.is_commercial = 1
           AND e.actual_unit_price_minor > 0
           AND e.reversed_at_epoch IS NULL''',
          variables: [
            for (final productId in productIds) Variable.withInt(productId),
          ],
          readsFrom: {
            db.latestProductPurchasePrices,
            db.purchasePriceEvents,
            db.purchaseLines,
          },
        )
        .get();
    return {
      for (final row in rows)
        row.read<int>('product_id'): _AcquisitionCost(
          sourceEventId: row.read<int>('source_event_id'),
          source:
              (row.readNullable<int>('net_amount_minor') ?? 0) > 0 &&
                  (row.readNullable<int>('base_quantity_milli') ?? 0) > 0
              ? 'purchase_net_cost'
              : 'latest_commercial_purchase_price',
          netAmountMinor: row.readNullable<int>('net_amount_minor'),
          baseQuantityMilli: row.readNullable<int>('base_quantity_milli'),
          baseUnitPriceNumeratorMinor: row.read<int>(
            'base_unit_price_numerator_minor',
          ),
          baseUnitPriceDenominator: row.read<int>(
            'base_unit_price_denominator',
          ),
        ),
    };
  }

  Future<void> _postStockAdjustments({
    required StockReconciliationConfirmation command,
    required FinancialDocument document,
    required Map<
      int,
      ({int quantityMilli, int carryingMinor, int sourceSequence})
    >
    current,
    required List<_StockAdjustmentPlan> plans,
  }) async {
    final locationId = document.locationId;
    if (locationId == null) {
      throw const DatabaseFailure('reconciliation_location_missing');
    }
    final adjustmentOperationId = 'stock-adjustment:${document.id}';
    final adjustmentPayload = [
      'stock_adjustment',
      document.id,
      for (final plan in plans)
        '${plan.lineId}:${plan.varianceMilli}:${plan.valueMinor}:${plan.valuationSource}:${plan.valuationSourceEventId ?? ''}',
    ].join('|');
    await _insertReceipt(
      operationId: adjustmentOperationId,
      payload: adjustmentPayload,
      count: plans.length,
      epoch: command.postedAtEpoch,
      resultCode: 'stock_adjustment',
    );
    final sequence = await _nextSequence();
    final total = plans.fold(
      0,
      (sum, plan) => _checkedAdd(sum, plan.valueMinor),
    );
    final adjustmentDocumentId = await db
        .into(db.financialDocuments)
        .insert(
          FinancialDocumentsCompanion.insert(
            externalId: 'stock-adjustment:${document.id}',
            operationId: adjustmentOperationId,
            documentType: 'stock_adjustment',
            locationId: Value(locationId),
            currencyCode: document.currencyCode,
            businessDate: document.businessDate,
            effectiveAtEpoch: command.postedAtEpoch,
            postingSequence: sequence,
            grossTotalMinor: total,
            discountTotalMinor: 0,
            netTotalMinor: total,
            paidTotalMinor: 0,
            createdAtEpoch: command.postedAtEpoch,
            postedAtEpoch: command.postedAtEpoch,
          ),
        );
    final journalLines = <_JournalLine>[];
    final movementIds = <int, int>{};
    final after = <int, ({int quantityMilli, int carryingMinor})>{};
    for (final plan in plans) {
      final before =
          current[plan.productId] ??
          (quantityMilli: 0, carryingMinor: 0, sourceSequence: 0);
      final nextQuantity = before.quantityMilli + plan.varianceMilli;
      final nextCarrying =
          before.carryingMinor +
          (plan.varianceMilli < 0 ? -plan.valueMinor : plan.valueMinor);
      if (nextQuantity < 0 || nextCarrying < 0) {
        throw const DatabaseFailure('stock_adjustment_projection_invalid');
      }
      after[plan.productId] = (
        quantityMilli: nextQuantity,
        carryingMinor: nextCarrying,
      );
      final movementId = await db
          .into(db.inventoryMovements)
          .insert(
            InventoryMovementsCompanion.insert(
              documentId: adjustmentDocumentId,
              stockReconciliationLineId: Value(plan.lineId),
              sourceLineId: Value(
                'stock-reconciliation-adjustment:${document.id}:${plan.lineId}',
              ),
              productId: plan.productId,
              locationId: locationId,
              quantityDeltaMilli: plan.varianceMilli,
              carryingValueDeltaMinor: plan.varianceMilli < 0
                  ? -plan.valueMinor
                  : plan.valueMinor,
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      movementIds[plan.lineId] = movementId;
      if (plan.varianceMilli < 0) {
        journalLines.add(
          _JournalLine('stock_shortage_expense', plan.valueMinor, 0),
        );
        journalLines.add(_JournalLine('inventory', 0, plan.valueMinor));
      } else {
        journalLines.add(_JournalLine('inventory', plan.valueMinor, 0));
        journalLines.add(
          _JournalLine('stock_surplus_adjustment', 0, plan.valueMinor),
        );
      }
    }
    final journalEntryId = await _insertJournal(
      adjustmentDocumentId,
      journalLines,
      command.postedAtEpoch,
    );
    for (final entry in after.entries) {
      await db
          .into(db.stockBalances)
          .insertOnConflictUpdate(
            StockBalancesCompanion.insert(
              productId: entry.key,
              locationId: locationId,
              quantityMilli: entry.value.quantityMilli,
              carryingCostMinor: entry.value.carryingMinor,
              sourceSequence: sequence,
            ),
          );
    }
    for (final plan in plans) {
      await (db.update(
        db.stockReconciliationLines,
      )..where((t) => t.id.equals(plan.lineId))).write(
        StockReconciliationLinesCompanion(
          status: const Value('adjusted'),
          valuationSource: Value(plan.valuationSource),
          valuationSourceEventId: Value(plan.valuationSourceEventId),
          valuationCostMinor: Value(plan.valueMinor),
          adjustmentDocumentId: Value(adjustmentDocumentId),
          adjustmentMovementId: Value(movementIds[plan.lineId]),
          adjustmentJournalEntryId: Value(journalEntryId),
        ),
      );
    }
    await db
        .into(db.documentLinks)
        .insert(
          DocumentLinksCompanion.insert(
            sourceDocumentId: document.id,
            relatedDocumentId: adjustmentDocumentId,
            linkKind: 'stock_adjustment',
          ),
        );
    await _insertSummary(
      externalId: 'stock-adjustment:${document.id}',
      documentType: 'stock_adjustment',
      partyId: null,
      totalMinor: total,
      businessDate: document.businessDate,
      effectiveAtEpoch: command.postedAtEpoch,
      sequence: sequence,
      status: 'posted',
    );
    await _setSummaryStatus(document.id, 'adjusted');
    await _commitReceipt(
      adjustmentOperationId,
      command.postedAtEpoch,
      adjustmentDocumentId,
    );
  }

  Future<void> _postCashAdjustment({
    required CashReconciliationConfirmation command,
    required CashReconciliation snapshot,
  }) async {
    final adjustmentOperationId = 'cash-adjustment:${snapshot.documentId}';
    final adjustmentPayload =
        'cash_adjustment|${snapshot.documentId}|${snapshot.varianceMinor}';
    await _insertReceipt(
      operationId: adjustmentOperationId,
      payload: adjustmentPayload,
      count: 1,
      epoch: command.postedAtEpoch,
      resultCode: 'cash_adjustment',
    );
    final document = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(snapshot.documentId))).getSingle();
    final sequence = await _nextSequence();
    final total = snapshot.varianceMinor.abs();
    final adjustmentDocumentId = await db
        .into(db.financialDocuments)
        .insert(
          FinancialDocumentsCompanion.insert(
            externalId: 'cash-adjustment:${snapshot.documentId}',
            operationId: adjustmentOperationId,
            documentType: 'cash_adjustment',
            cashboxCode: Value(snapshot.cashboxCode),
            currencyCode: document.currencyCode,
            businessDate: document.businessDate,
            effectiveAtEpoch: command.postedAtEpoch,
            postingSequence: sequence,
            grossTotalMinor: total,
            discountTotalMinor: 0,
            netTotalMinor: total,
            paidTotalMinor: 0,
            createdAtEpoch: command.postedAtEpoch,
            postedAtEpoch: command.postedAtEpoch,
          ),
        );
    final cashEntryId = await db
        .into(db.cashEntries)
        .insert(
          CashEntriesCompanion.insert(
            documentId: adjustmentDocumentId,
            cashboxCode: snapshot.cashboxCode,
            deltaMinor: snapshot.varianceMinor,
            entryKind: snapshot.varianceMinor < 0
                ? 'cash_reconciliation_shortage'
                : 'cash_reconciliation_surplus',
            createdAtEpoch: command.postedAtEpoch,
          ),
        );
    await db
        .into(db.cashBalances)
        .insertOnConflictUpdate(
          CashBalancesCompanion.insert(
            cashboxCode: snapshot.cashboxCode,
            balanceMinor: snapshot.actualBalanceMinor,
            sourceSequence: sequence,
          ),
        );
    final journalEntryId = await _insertJournal(
      adjustmentDocumentId,
      snapshot.varianceMinor < 0
          ? [
              _JournalLine('cash_shortage_variance', total, 0),
              _JournalLine('cash', 0, total),
            ]
          : [
              _JournalLine('cash', total, 0),
              _JournalLine('cash_surplus_variance', 0, total),
            ],
      command.postedAtEpoch,
    );
    await (db.update(
      db.cashReconciliations,
    )..where((t) => t.documentId.equals(snapshot.documentId))).write(
      CashReconciliationsCompanion(
        status: const Value('adjusted'),
        adjustmentDocumentId: Value(adjustmentDocumentId),
        adjustmentCashEntryId: Value(cashEntryId),
        adjustmentJournalEntryId: Value(journalEntryId),
      ),
    );
    await db
        .into(db.documentLinks)
        .insert(
          DocumentLinksCompanion.insert(
            sourceDocumentId: snapshot.documentId,
            relatedDocumentId: adjustmentDocumentId,
            linkKind: 'cash_adjustment',
          ),
        );
    await _insertSummary(
      externalId: 'cash-adjustment:${snapshot.documentId}',
      documentType: 'cash_adjustment',
      partyId: null,
      totalMinor: total,
      businessDate: document.businessDate,
      effectiveAtEpoch: command.postedAtEpoch,
      sequence: sequence,
      status: 'posted',
    );
    await _setSummaryStatus(snapshot.documentId, 'adjusted');
    await _commitReceipt(
      adjustmentOperationId,
      command.postedAtEpoch,
      adjustmentDocumentId,
    );
  }

  Future<int> _insertJournal(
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
              partyId: const Value(null),
              debitMinor: line.debit,
              creditMinor: line.credit,
            ),
          );
    }
    return entryId;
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
    await ReportProjectionRepository.applyDocument(db, documentId);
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

  static int _checkedAdd(int left, int right) {
    final value = BigInt.from(left) + BigInt.from(right);
    if (value < BigInt.zero || value > BigInt.from(Money.maxMinorUnits)) {
      throw const ValidationFailure('money_overflow');
    }
    return value.toInt();
  }

  static int _floorRatio(BigInt numerator, BigInt denominator) {
    if (numerator <= BigInt.zero || denominator <= BigInt.zero) {
      throw const ReconciliationPolicyFailure('stock_surplus_cost_invalid');
    }
    final value = numerator ~/ denominator;
    if (value <= BigInt.zero || value > BigInt.from(Money.maxMinorUnits)) {
      throw const ReconciliationPolicyFailure('stock_surplus_cost_invalid');
    }
    return value.toInt();
  }

  static String _lineStatus(database.StockReconciliationLine line) {
    final actual = line.actualQuantityMilli;
    if (actual == null) return 'not_counted';
    final variance = actual - line.expectedQuantityMilli;
    if (variance == 0) return 'matched';
    return variance < 0 ? 'shortage' : 'surplus';
  }

  static void _validateStockCommand(StockReconciliationCommand command) {
    if (command.operationId.trim().isEmpty ||
        command.lines.isEmpty ||
        command.lines.length > 200 ||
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

final class _StockAdjustmentPlan {
  const _StockAdjustmentPlan({
    required this.lineId,
    required this.productId,
    required this.varianceMilli,
    required this.valueMinor,
    required this.valuationSource,
    this.valuationSourceEventId,
  });

  final int lineId;
  final int productId;
  final int varianceMilli;
  final int valueMinor;
  final String valuationSource;
  final int? valuationSourceEventId;
}

final class _AcquisitionCost {
  const _AcquisitionCost({
    required this.sourceEventId,
    required this.source,
    required this.netAmountMinor,
    required this.baseQuantityMilli,
    required this.baseUnitPriceNumeratorMinor,
    required this.baseUnitPriceDenominator,
  });

  final int sourceEventId;
  final String source;
  final int? netAmountMinor;
  final int? baseQuantityMilli;
  final int baseUnitPriceNumeratorMinor;
  final int baseUnitPriceDenominator;

  int valueFor(int quantityMilli) {
    if (quantityMilli <= 0) {
      throw const ReconciliationPolicyFailure('stock_surplus_cost_invalid');
    }
    final net = netAmountMinor;
    final quantity = baseQuantityMilli;
    if (net != null && net > 0 && quantity != null && quantity > 0) {
      return ReconciliationPostingRepository._floorRatio(
        BigInt.from(net) * BigInt.from(quantityMilli),
        BigInt.from(quantity),
      );
    }
    return ReconciliationPostingRepository._floorRatio(
      BigInt.from(baseUnitPriceNumeratorMinor) * BigInt.from(quantityMilli),
      BigInt.from(baseUnitPriceDenominator) * BigInt.from(Quantity.scale),
    );
  }
}

final class _JournalLine {
  const _JournalLine(this.accountRole, this.debit, this.credit);

  final String accountRole;
  final int debit;
  final int credit;
}
