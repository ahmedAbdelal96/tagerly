import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart';
import 'backend_read_repository.dart';
import 'correction_contracts.dart';
import 'expense_posting_repository.dart';
import 'expense_posting_contracts.dart';
import 'purchase_posting_repository.dart';
import 'purchase_posting_contracts.dart';
import 'report_projection_repository.dart';
import 'sale_posting_repository.dart';
import 'sale_posting_contracts.dart';

/// Safe, auditable cancellation and replacement boundary for posted operations.
/// It never edits or deletes the original document.
final class CorrectionRepository {
  CorrectionRepository(this.db);

  final AppDatabase db;

  Future<CorrectionPreview> preview(int originalDocumentId) async {
    final original = await _document(originalDocumentId);
    final record =
        await (db.select(db.correctionRecords)
              ..where((t) => t.originalDocumentId.equals(originalDocumentId)))
            .getSingleOrNull();
    if (record != null) {
      return CorrectionPreview(
        originalDocumentId: originalDocumentId,
        documentType: original.documentType,
        businessDate: original.businessDate,
        total: Money(original.netTotalMinor),
        status: record.correctionKind == 'replace' ? 'replaced' : 'cancelled',
        canCancel: false,
        canReplace: false,
        replacementDocumentId: record.replacementDocumentId,
      );
    }
    final blocked = await _dependencyReason(original);
    final supported = _supported(original.documentType);
    final reason = supported ? blocked : 'document_type_not_supported';
    return CorrectionPreview(
      originalDocumentId: originalDocumentId,
      documentType: original.documentType,
      businessDate: original.businessDate,
      total: Money(original.netTotalMinor),
      status: reason == null ? 'ready' : 'blocked',
      canCancel: reason == null,
      canReplace: reason == null && _replaceable(original.documentType),
      blockedReason: reason,
    );
  }

  Future<CorrectionResult> cancel(CorrectionCommand command) async {
    return db.transaction(() async {
      final existing = await _existing(command, 'cancel');
      if (existing != null) return existing;
      final original = await _document(command.originalDocumentId);
      _validateDates(command, original);
      await _ensureSafe(original);
      final contribution =
          await ReportProjectionRepository.readDocumentContribution(
            db,
            original.id,
          );
      final receiptId = command.operationId.trim();
      await _insertReceipt(
        receiptId,
        _payload(command, 'cancel'),
        command.postedAtEpoch,
      );
      final reversal = await _reverse(original, command, contribution);
      await db
          .into(db.correctionRecords)
          .insert(
            CorrectionRecordsCompanion.insert(
              operationId: receiptId,
              originalDocumentId: original.id,
              reversalDocumentId: reversal,
              correctionKind: 'cancel',
              status: 'committed',
              reason: command.reason.trim(),
              businessDate: original.businessDate,
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _commitReceipt(receiptId, command.postedAtEpoch, reversal);
      return CorrectionResult(
        operationId: receiptId,
        originalDocumentId: original.id,
        reversalDocumentId: reversal,
        wasExisting: false,
      );
    });
  }

  Future<CorrectionResult> replacePurchase(
    PurchaseReplacementCommand command,
  ) => _replace(
    command.correction,
    command.replacement,
    'purchase',
    (replacement) => PurchasePostingRepository(db).postPurchase(replacement),
  );

  Future<CorrectionResult> replaceSale(SaleReplacementCommand command) =>
      _replace(
        command.correction,
        command.replacement,
        'sale',
        (replacement) => SalePostingRepository(db).postSale(replacement),
      );

  Future<CorrectionResult> replaceCustomerCollection(
    CustomerCollectionReplacementCommand command,
  ) => _replace(
    command.correction,
    command.replacement,
    'customer_collection',
    (replacement) =>
        SalePostingRepository(db).postCustomerCollection(replacement),
  );

  Future<CorrectionResult> replaceSupplierPayment(
    SupplierPaymentReplacementCommand command,
  ) => _replace(
    command.correction,
    command.replacement,
    'supplier_payment',
    (replacement) =>
        PurchasePostingRepository(db).postSupplierPayment(replacement),
  );

  Future<CorrectionResult> replaceExpense(ExpenseReplacementCommand command) =>
      _replace(
        command.correction,
        command.replacement,
        'expense',
        (replacement) => ExpensePostingRepository(db).postExpense(replacement),
      );

  Future<CorrectionResult> _replace<T>(
    CorrectionCommand command,
    T replacement,
    String expectedType,
    Future<dynamic> Function(T) postReplacement,
  ) async {
    return db.transaction(() async {
      final existing = await _existing(command, 'replace');
      if (existing != null) return existing;
      final original = await _document(command.originalDocumentId);
      _validateDates(command, original);
      if (original.documentType != expectedType) {
        throw const CorrectionBlockedFailure('replacement_type_mismatch');
      }
      await _ensureSafe(original);
      _validateReplacementDates(
        replacement,
        command,
        original,
        command.operationId,
      );
      final contribution =
          await ReportProjectionRepository.readDocumentContribution(
            db,
            original.id,
          );
      final receiptId = command.operationId.trim();
      await _insertReceipt(
        receiptId,
        _payload(command, 'replace'),
        command.postedAtEpoch,
      );
      final reversal = await _reverse(original, command, contribution);
      final replacementResult = await postReplacement(replacement);
      final replacementDocumentId = _resultDocumentId(replacementResult);
      await db
          .into(db.correctionRecords)
          .insert(
            CorrectionRecordsCompanion.insert(
              operationId: receiptId,
              originalDocumentId: original.id,
              reversalDocumentId: reversal,
              replacementDocumentId: Value(replacementDocumentId),
              correctionKind: 'replace',
              status: 'committed',
              reason: command.reason.trim(),
              businessDate: original.businessDate,
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _commitReceipt(
        receiptId,
        command.postedAtEpoch,
        replacementDocumentId,
      );
      return CorrectionResult(
        operationId: receiptId,
        originalDocumentId: original.id,
        reversalDocumentId: reversal,
        replacementDocumentId: replacementDocumentId,
        wasExisting: false,
      );
    });
  }

  Future<int> _reverse(
    FinancialDocument original,
    CorrectionCommand command,
    ReportContribution contribution,
  ) async {
    final operationId = command.operationId.trim();
    final reversalOperationId = 'correction-reversal:$operationId';
    await _insertReceipt(
      reversalOperationId,
      'reversal:$operationId',
      command.postedAtEpoch,
    );
    final reversalId = await db
        .into(db.financialDocuments)
        .insert(
          FinancialDocumentsCompanion.insert(
            externalId: 'return-correction:$operationId',
            operationId: reversalOperationId,
            documentType: 'return_correction',
            supplierId: Value(original.supplierId),
            customerId: Value(original.customerId),
            locationId: Value(original.locationId),
            cashboxCode: Value(original.cashboxCode),
            currencyCode: original.currencyCode,
            businessDate: original.businessDate,
            effectiveAtEpoch: command.effectiveAtEpoch,
            postingSequence: await _nextSequence(),
            grossTotalMinor: original.netTotalMinor,
            discountTotalMinor: 0,
            netTotalMinor: original.netTotalMinor,
            paidTotalMinor: 0,
            createdAtEpoch: command.postedAtEpoch,
            postedAtEpoch: command.postedAtEpoch,
            note: Value(command.reason.trim()),
          ),
        );
    await db
        .into(db.documentLinks)
        .insert(
          DocumentLinksCompanion.insert(
            sourceDocumentId: original.id,
            relatedDocumentId: reversalId,
            linkKind: 'correction_reversal',
          ),
        );
    await _reverseInventory(original.id, reversalId, command);
    await _reverseCustomers(original.id, reversalId, command);
    await _reverseSuppliers(original.id, reversalId, command);
    await _reverseCash(original.id, reversalId, command);
    await _reverseJournal(original.id, reversalId, command.postedAtEpoch);
    if (original.documentType == 'purchase') {
      await _reversePrices(original, command);
    }
    await ReportProjectionRepository.applySignedCorrection(
      db,
      reversalId,
      contribution,
    );
    await _commitReceipt(
      reversalOperationId,
      command.postedAtEpoch,
      reversalId,
    );
    await db
        .into(db.documentSummaries)
        .insert(
          DocumentSummariesCompanion.insert(
            externalId: 'return-correction:$operationId',
            documentType: 'return_correction',
            businessDate: original.businessDate,
            effectiveAtEpoch: command.effectiveAtEpoch,
            postingSequence: await _documentSequence(reversalId),
            partyId: Value(original.customerId ?? original.supplierId),
            totalMinor: original.netTotalMinor,
            status: 'posted',
          ),
        );
    return reversalId;
  }

  Future<void> _reverseInventory(
    int originalDocumentId,
    int reversalDocumentId,
    CorrectionCommand command,
  ) async {
    final rows = await (db.select(
      db.inventoryMovements,
    )..where((t) => t.documentId.equals(originalDocumentId))).get();
    for (final row in rows) {
      await _updateStock(
        row.productId,
        row.locationId,
        -row.quantityDeltaMilli,
        -row.carryingValueDeltaMinor,
        await _documentSequence(reversalDocumentId),
      );
      await db
          .into(db.inventoryMovements)
          .insert(
            InventoryMovementsCompanion.insert(
              documentId: reversalDocumentId,
              correctionDocumentId: Value(reversalDocumentId),
              sourceLineId: Value(
                'correction:${command.operationId}:${row.id}',
              ),
              productId: row.productId,
              locationId: row.locationId,
              quantityDeltaMilli: -row.quantityDeltaMilli,
              carryingValueDeltaMinor: -row.carryingValueDeltaMinor,
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
    }
  }

  Future<void> _reverseCustomers(
    int originalDocumentId,
    int reversalDocumentId,
    CorrectionCommand command,
  ) async {
    final rows = await (db.select(
      db.customerEntries,
    )..where((t) => t.documentId.equals(originalDocumentId))).get();
    for (final row in rows) {
      await db
          .into(db.customerEntries)
          .insert(
            CustomerEntriesCompanion.insert(
              documentId: reversalDocumentId,
              partyId: row.partyId,
              receivableDeltaMinor: -row.receivableDeltaMinor,
              creditDeltaMinor: -row.creditDeltaMinor,
              entryKind: 'correction_reversal',
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: await _documentSequence(reversalDocumentId),
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      final balance = await (db.select(
        db.partyBalances,
      )..where((t) => t.partyId.equals(row.partyId))).getSingleOrNull();
      final receivable =
          (balance?.receivableMinor ?? 0) - row.receivableDeltaMinor;
      final credit = (balance?.creditMinor ?? 0) - row.creditDeltaMinor;
      if (receivable < 0 || credit < 0) {
        throw const CorrectionBlockedFailure(
          'customer_balance_would_be_negative',
        );
      }
      await _updateParty(
        row.partyId,
        receivable,
        credit,
        balance,
        await _documentSequence(reversalDocumentId),
      );
    }
  }

  Future<void> _reverseSuppliers(
    int originalDocumentId,
    int reversalDocumentId,
    CorrectionCommand command,
  ) async {
    final rows = await (db.select(
      db.supplierEntries,
    )..where((t) => t.documentId.equals(originalDocumentId))).get();
    for (final row in rows) {
      await db
          .into(db.supplierEntries)
          .insert(
            SupplierEntriesCompanion.insert(
              documentId: reversalDocumentId,
              partyId: row.partyId,
              payableDeltaMinor: -row.payableDeltaMinor,
              advanceDeltaMinor: -row.advanceDeltaMinor,
              entryKind: 'correction_reversal',
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      final balance = await (db.select(
        db.partyBalances,
      )..where((t) => t.partyId.equals(row.partyId))).getSingleOrNull();
      final payable = (balance?.payableMinor ?? 0) - row.payableDeltaMinor;
      final advance =
          (balance?.supplierAdvanceMinor ?? 0) - row.advanceDeltaMinor;
      if (payable < 0 || advance < 0) {
        throw const CorrectionBlockedFailure(
          'supplier_balance_would_be_negative',
        );
      }
      await _updateSupplier(
        row.partyId,
        payable,
        advance,
        balance,
        await _documentSequence(reversalDocumentId),
      );
    }
  }

  Future<void> _reverseCash(
    int originalDocumentId,
    int reversalDocumentId,
    CorrectionCommand command,
  ) async {
    final rows = await (db.select(
      db.cashEntries,
    )..where((t) => t.documentId.equals(originalDocumentId))).get();
    for (final row in rows) {
      await db
          .into(db.cashEntries)
          .insert(
            CashEntriesCompanion.insert(
              documentId: reversalDocumentId,
              cashboxCode: row.cashboxCode,
              deltaMinor: -row.deltaMinor,
              entryKind: 'correction_reversal',
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _updateCash(
        row.cashboxCode,
        -row.deltaMinor,
        await _documentSequence(reversalDocumentId),
      );
    }
  }

  Future<void> _reverseJournal(
    int originalDocumentId,
    int reversalDocumentId,
    int epoch,
  ) async {
    final journal = await (db.select(
      db.journalEntries,
    )..where((t) => t.documentId.equals(originalDocumentId))).getSingleOrNull();
    if (journal == null) {
      throw const DatabaseFailure('journal_missing_for_correction');
    }
    final lines = await (db.select(
      db.journalLines,
    )..where((t) => t.journalEntryId.equals(journal.id))).get();
    final id = await db
        .into(db.journalEntries)
        .insert(
          JournalEntriesCompanion.insert(
            documentId: reversalDocumentId,
            totalDebitMinor: journal.totalDebitMinor,
            totalCreditMinor: journal.totalCreditMinor,
            createdAtEpoch: epoch,
          ),
        );
    await db.batch(
      (batch) => batch.insertAll(db.journalLines, [
        for (final line in lines)
          JournalLinesCompanion.insert(
            journalEntryId: id,
            lineNumber: line.lineNumber,
            accountRole: line.accountRole,
            partyId: Value(line.partyId),
            debitMinor: line.creditMinor,
            creditMinor: line.debitMinor,
          ),
      ]),
    );
  }

  Future<void> _reversePrices(
    FinancialDocument original,
    CorrectionCommand command,
  ) async {
    final events = await (db.select(
      db.purchasePriceEvents,
    )..where((t) => t.sourceOperationId.equals(original.operationId))).get();
    for (final event in events) {
      await (db.update(
        db.purchasePriceEvents,
      )..where((t) => t.id.equals(event.id))).write(
        PurchasePriceEventsCompanion(
          reversedAtEpoch: Value(command.postedAtEpoch),
        ),
      );
      await db
          .into(db.purchasePriceReversals)
          .insert(
            PurchasePriceReversalsCompanion.insert(
              sourceEventId: event.id,
              reversedAtEpoch: command.postedAtEpoch,
              reason: Value(command.reason.trim()),
            ),
          );
      await BackendReadRepository(db)
          .refreshLatestPurchasePriceProjection(event.productId);
    }
  }

  Future<void> _ensureSafe(FinancialDocument original) async {
    final existing =
        await (db.select(db.correctionRecords)
              ..where((t) => t.originalDocumentId.equals(original.id)))
            .getSingleOrNull();
    if (existing != null) {
      throw const CorrectionBlockedFailure('already_corrected');
    }
    final reason = await _dependencyReason(original);
    if (reason != null) throw CorrectionBlockedFailure(reason);
    if (original.documentType == 'expense') return;
    if (original.documentType == 'cash_funding' ||
        original.documentType == 'owner_withdrawal' ||
        original.documentType.contains('reconciliation') ||
        original.documentType.endsWith('adjustment') ||
        original.documentType == 'purchase_return' ||
        original.documentType == 'sale_return') {
      throw const CorrectionBlockedFailure('document_type_not_supported');
    }
  }

  Future<String?> _dependencyReason(FinancialDocument original) async {
    if (!_supported(original.documentType)) {
      return 'document_type_not_supported';
    }
    final sourceLinks = await (db.select(
      db.documentLinks,
    )..where((t) => t.sourceDocumentId.equals(original.id))).get();
    if (sourceLinks.any((link) => link.linkKind != 'correction_reversal')) {
      return 'dependent_return_or_linked_document';
    }
    final movements = await (db.select(
      db.inventoryMovements,
    )..where((t) => t.documentId.equals(original.id))).get();
    if (movements.isNotEmpty && original.documentType != 'expense') {
      final minimumId = movements
          .map((row) => row.id)
          .reduce((a, b) => a < b ? a : b);
      final later =
          await (db.select(db.inventoryMovements)
                ..where(
                  (t) =>
                      t.id.isBiggerThanValue(minimumId) &
                      t.documentId.isNotValue(original.id) &
                      t.productId.isIn(movements.map((row) => row.productId)) &
                      t.locationId.isIn(movements.map((row) => row.locationId)),
                )
                ..limit(1))
              .getSingleOrNull();
      if (later != null) return 'later_stock_activity';
    }
    if (original.customerId != null) {
      final entries = await (db.select(
        db.customerEntries,
      )..where((t) => t.documentId.equals(original.id))).get();
      if (entries.isNotEmpty) {
        final maxId = entries
            .map((row) => row.id)
            .reduce((a, b) => a > b ? a : b);
        final later =
            await (db.select(db.customerEntries)
                  ..where(
                    (t) =>
                        t.partyId.equals(original.customerId!) &
                        t.id.isBiggerThanValue(maxId),
                  )
                  ..limit(1))
                .getSingleOrNull();
        if (later != null) return 'later_customer_activity';
      }
    }
    if (original.supplierId != null) {
      final entries = await (db.select(
        db.supplierEntries,
      )..where((t) => t.documentId.equals(original.id))).get();
      if (entries.isNotEmpty) {
        final maxId = entries
            .map((row) => row.id)
            .reduce((a, b) => a > b ? a : b);
        final later =
            await (db.select(db.supplierEntries)
                  ..where(
                    (t) =>
                        t.partyId.equals(original.supplierId!) &
                        t.id.isBiggerThanValue(maxId),
                  )
                  ..limit(1))
                .getSingleOrNull();
        if (later != null) return 'later_supplier_activity';
      }
    }
    if (original.documentType == 'opening_cash' &&
        original.cashboxCode != null) {
      final openingEntry = await (db.select(
        db.cashEntries,
      )..where((t) => t.documentId.equals(original.id))).getSingleOrNull();
      final entry = openingEntry == null
          ? null
          : await (db.select(db.cashEntries)
                  ..where(
                    (t) =>
                        t.cashboxCode.equals(original.cashboxCode!) &
                        t.id.isBiggerThanValue(openingEntry.id),
                  )
                  ..limit(1))
                .getSingleOrNull();
      if (entry != null) return 'later_cash_activity';
    }
    return null;
  }

  Future<FinancialDocument> _document(int id) async =>
      (await (db.select(
        db.financialDocuments,
      )..where((t) => t.id.equals(id))).getSingleOrNull()) ??
      (throw const CorrectionBlockedFailure('original_document_missing'));

  Future<CorrectionResult?> _existing(
    CorrectionCommand command,
    String kind,
  ) async {
    final row =
        await (db.select(db.operationReceipts)
              ..where((t) => t.operationId.equals(command.operationId.trim())))
            .getSingleOrNull();
    if (row == null) return null;
    if (row.payloadHash != _payload(command, kind) ||
        row.status != 'committed') {
      throw IdempotencyConflictFailure(command.operationId);
    }
    final record =
        await (db.select(db.correctionRecords)
              ..where((t) => t.operationId.equals(command.operationId.trim())))
            .getSingle();
    return CorrectionResult(
      operationId: command.operationId.trim(),
      originalDocumentId: record.originalDocumentId,
      reversalDocumentId: record.reversalDocumentId,
      replacementDocumentId: record.replacementDocumentId,
      wasExisting: true,
    );
  }

  Future<void> _insertReceipt(
    String operationId,
    String payload,
    int epoch,
  ) async {
    await db
        .into(db.operationReceipts)
        .insert(
          OperationReceiptsCompanion.insert(
            operationId: operationId,
            payloadHash: payload,
            resultCode: 'pending_correction',
            resultCount: 1,
            status: 'pending',
            createdAtEpoch: epoch,
          ),
        );
  }

  Future<void> _commitReceipt(
    String operationId,
    int epoch,
    int resultDocumentId,
  ) async {
    await (db.update(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId))).write(
      OperationReceiptsCompanion(
        status: const Value('committed'),
        committedAtEpoch: Value(epoch),
        resultDocumentId: Value(resultDocumentId),
      ),
    );
  }

  Future<void> _updateStock(
    int productId,
    int locationId,
    int qty,
    int value,
    int sequence,
  ) async {
    final current =
        await (db.select(db.stockBalances)..where(
              (t) =>
                  t.productId.equals(productId) &
                  t.locationId.equals(locationId),
            ))
            .getSingleOrNull();
    final nextQty = (current?.quantityMilli ?? 0) + qty;
    final nextValue = (current?.carryingCostMinor ?? 0) + value;
    if (nextQty < 0 || nextValue < 0) {
      throw const CorrectionBlockedFailure('stock_would_be_negative');
    }
    await db
        .into(db.stockBalances)
        .insertOnConflictUpdate(
          StockBalancesCompanion.insert(
            productId: productId,
            locationId: locationId,
            quantityMilli: nextQty,
            carryingCostMinor: nextValue,
            sourceSequence: sequence,
          ),
        );
  }

  Future<void> _updateParty(
    int id,
    int receivable,
    int credit,
    PartyBalance? current,
    int sequence,
  ) async => db
      .into(db.partyBalances)
      .insertOnConflictUpdate(
        PartyBalancesCompanion.insert(
          partyId: Value(id),
          receivableMinor: Value(receivable),
          payableMinor: Value(current?.payableMinor ?? 0),
          creditMinor: Value(credit),
          supplierAdvanceMinor: Value(current?.supplierAdvanceMinor ?? 0),
          sourceSequence: sequence,
        ),
      );
  Future<void> _updateSupplier(
    int id,
    int payable,
    int advance,
    PartyBalance? current,
    int sequence,
  ) async => db
      .into(db.partyBalances)
      .insertOnConflictUpdate(
        PartyBalancesCompanion.insert(
          partyId: Value(id),
          receivableMinor: Value(current?.receivableMinor ?? 0),
          payableMinor: Value(payable),
          creditMinor: Value(current?.creditMinor ?? 0),
          supplierAdvanceMinor: Value(advance),
          sourceSequence: sequence,
        ),
      );
  Future<void> _updateCash(String cashbox, int delta, int sequence) async {
    final current = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(cashbox))).getSingleOrNull();
    final next = (current?.balanceMinor ?? 0) + delta;
    if (next < 0) {
      throw const CorrectionBlockedFailure('cash_would_be_negative');
    }
    await db
        .into(db.cashBalances)
        .insertOnConflictUpdate(
          CashBalancesCompanion.insert(
            cashboxCode: cashbox,
            balanceMinor: next,
            sourceSequence: sequence,
          ),
        );
  }

  Future<int> _nextSequence() async =>
      (await db
              .customSelect(
                'SELECT COALESCE(MAX(posting_sequence), 0) + 1 AS next_sequence FROM financial_documents',
                readsFrom: {db.financialDocuments},
              )
              .getSingle())
          .read<int>('next_sequence');
  Future<int> _documentSequence(int id) async => (await (db.select(
    db.financialDocuments,
  )..where((t) => t.id.equals(id))).getSingle()).postingSequence;

  static bool _supported(String type) => {
    'purchase',
    'sale',
    'customer_collection',
    'supplier_payment',
    'expense',
    'opening_cash',
    'opening_stock',
    'opening_party',
  }.contains(type);
  static bool _replaceable(String type) => {
    'purchase',
    'sale',
    'customer_collection',
    'supplier_payment',
    'expense',
  }.contains(type);
  static String _payload(CorrectionCommand c, String kind) => [
    'correction',
    kind,
    c.originalDocumentId,
    c.businessDate,
    c.effectiveAtEpoch,
    c.postedAtEpoch,
    c.reason.trim(),
  ].join('|');

  static void _validateDates(CorrectionCommand c, FinancialDocument original) {
    if (c.operationId.trim().isEmpty ||
        c.reason.trim().isEmpty ||
        c.businessDate != original.businessDate ||
        c.effectiveAtEpoch < 0 ||
        c.postedAtEpoch < 0) {
      throw const ValidationFailure('correction_input_invalid');
    }
  }

  static void _validateReplacementDates<T>(
    T replacement,
    CorrectionCommand c,
    FinancialDocument original,
    String operationId,
  ) {
    if (operationId.trim().isEmpty) {
      throw const ValidationFailure('correction_input_invalid');
    }
    final dates = switch (replacement) {
      PurchasePostingCommand value => (
        value.operationId,
        value.businessDate,
        value.supplierId == original.supplierId,
        value.currencyCode.trim().toUpperCase() == original.currencyCode,
        value.cashboxCode.trim() == (original.cashboxCode ?? 'main'),
        value.locationId == null || value.locationId == original.locationId,
      ),
      SalePostingCommand value => (
        value.operationId,
        value.businessDate,
        value.customerId == original.customerId,
        value.currencyCode.trim().toUpperCase() == original.currencyCode,
        value.cashboxCode.trim() == (original.cashboxCode ?? 'main'),
        value.locationId == null || value.locationId == original.locationId,
      ),
      CustomerCollectionCommand value => (
        value.operationId,
        value.businessDate,
        value.customerId == original.customerId,
        value.currencyCode.trim().toUpperCase() == original.currencyCode,
        value.cashboxCode.trim() == (original.cashboxCode ?? 'main'),
        true,
      ),
      SupplierPaymentCommand value => (
        value.operationId,
        value.businessDate,
        value.supplierId == original.supplierId,
        value.currencyCode.trim().toUpperCase() == original.currencyCode,
        value.cashboxCode.trim() == (original.cashboxCode ?? 'main'),
        true,
      ),
      ExpensePostingCommand value => (
        value.operationId,
        value.businessDate,
        true,
        value.currencyCode.trim().toUpperCase() == original.currencyCode,
        value.cashboxCode.trim() == (original.cashboxCode ?? 'main'),
        true,
      ),
      _ => throw const ValidationFailure('correction_replacement_invalid'),
    };
    if (dates.$1.trim().isEmpty ||
        dates.$1.trim() == operationId.trim() ||
        dates.$2 != c.businessDate ||
        !dates.$3 ||
        !dates.$4 ||
        !dates.$5 ||
        !dates.$6) {
      throw const ValidationFailure('correction_replacement_period_invalid');
    }
  }

  static int _resultDocumentId(dynamic result) => switch (result) {
    PurchasePostingResult value => value.documentId,
    SalePostingResult value => value.documentId,
    CustomerCollectionResult value => value.documentId,
    SupplierPaymentResult value => value.documentId,
    ExpensePostingResult value => value.documentId,
    _ => throw const DatabaseFailure('replacement_result_missing'),
  };
}
