import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/formatting/search_key.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart' hide ExpenseCategory;
import 'expense_posting_contracts.dart';
import 'report_projection_repository.dart';

/// Atomic posting boundary for ordinary business expenses and owner
/// withdrawals. The two operations intentionally share cash safeguards but
/// remain different document types and journal roles.
final class ExpensePostingRepository {
  ExpensePostingRepository(this.db);

  final AppDatabase db;

  Future<List<ExpenseCategory>> listExpenseCategories({
    bool includeInactive = false,
    int limit = 100,
  }) async {
    if (limit <= 0 || limit > 100) {
      throw const ValidationFailure('category_limit_invalid');
    }
    final query = db.select(db.expenseCategories)
      ..limit(limit)
      ..orderBy([
        (t) => OrderingTerm(expression: t.normalizedName),
        (t) => OrderingTerm(expression: t.id),
      ]);
    if (!includeInactive) {
      query.where((t) => t.active.equals(true));
    }
    final rows = await query.get();
    return rows
        .map(
          (row) => ExpenseCategory(
            id: row.id,
            code: row.code,
            name: row.name,
            isActive: row.active,
            isSystem: row.isSystem,
          ),
        )
        .toList(growable: false);
  }

  Future<ExpenseCategory> createCategory(
    ExpenseCategoryCreateCommand command,
  ) async {
    final code = SearchKey.normalize(command.code);
    final name = command.name.trim();
    if (code.isEmpty || name.isEmpty || command.createdAtEpoch < 0) {
      throw const ValidationFailure('category_identity_invalid');
    }
    return db.transaction(() async {
      try {
        final id = await db
            .into(db.expenseCategories)
            .insert(
              ExpenseCategoriesCompanion.insert(
                code: code,
                name: name,
                normalizedName: SearchKey.normalize(name),
                createdAtEpoch: command.createdAtEpoch,
              ),
            );
        return ExpenseCategory(
          id: id,
          code: code,
          name: name,
          isActive: true,
          isSystem: false,
        );
      } catch (error) {
        throw ValidationFailure('category_code_conflict', '$error');
      }
    });
  }

  Future<ExpenseCategory> renameCategory(
    ExpenseCategoryRenameCommand command,
  ) async {
    final name = command.name.trim();
    if (command.categoryId <= 0 || name.isEmpty) {
      throw const ValidationFailure('category_name_invalid');
    }
    final changed =
        await (db.update(
          db.expenseCategories,
        )..where((t) => t.id.equals(command.categoryId))).write(
          ExpenseCategoriesCompanion(
            name: Value(name),
            normalizedName: Value(SearchKey.normalize(name)),
          ),
        );
    if (changed == 0) throw const ValidationFailure('category_not_found');
    final row = await (db.select(
      db.expenseCategories,
    )..where((t) => t.id.equals(command.categoryId))).getSingle();
    return ExpenseCategory(
      id: row.id,
      code: row.code,
      name: row.name,
      isActive: row.active,
      isSystem: row.isSystem,
    );
  }

  Future<ExpenseCategory> setCategoryActive(
    ExpenseCategoryActivationCommand command,
  ) async {
    if (command.categoryId <= 0) {
      throw const ValidationFailure('category_not_found');
    }
    final changed =
        await (db.update(db.expenseCategories)
              ..where((t) => t.id.equals(command.categoryId)))
            .write(ExpenseCategoriesCompanion(active: Value(command.isActive)));
    if (changed == 0) throw const ValidationFailure('category_not_found');
    final row = await (db.select(
      db.expenseCategories,
    )..where((t) => t.id.equals(command.categoryId))).getSingle();
    return ExpenseCategory(
      id: row.id,
      code: row.code,
      name: row.name,
      isActive: row.active,
      isSystem: row.isSystem,
    );
  }

  Future<ExpensePostingResult> postExpense(ExpensePostingCommand command) {
    _validateCommon(
      operationId: command.operationId,
      amount: command.amount,
      currencyCode: command.currencyCode,
      cashboxCode: command.cashboxCode,
      businessDate: command.businessDate,
      effectiveAtEpoch: command.effectiveAtEpoch,
      postedAtEpoch: command.postedAtEpoch,
      code: 'expense_invalid',
    );
    if (command.categoryId <= 0) {
      throw const ValidationFailure('category_not_found');
    }
    final operationId = command.operationId.trim();
    final cashbox = command.cashboxCode.trim();
    final currency = command.currencyCode.trim().toUpperCase();
    final note = command.note?.trim() ?? '';
    final payload = [
      'expense',
      operationId,
      command.categoryId,
      command.amount.minorUnits,
      currency,
      cashbox,
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
      note,
    ].join('|');
    return db.transaction(() async {
      final existing = await _findExisting(operationId, payload);
      if (existing != null) {
        final row = await (db.select(
          db.expenseEntries,
        )..where((t) => t.documentId.equals(existing))).getSingle();
        return ExpensePostingResult(
          operationId: operationId,
          documentId: existing,
          amount: command.amount,
          categoryCode: row.categoryCodeSnapshot,
          wasExisting: true,
        );
      }
      final category = await (db.select(
        db.expenseCategories,
      )..where((t) => t.id.equals(command.categoryId))).getSingleOrNull();
      if (category == null || !category.active) {
        throw const ValidationFailure('category_unavailable');
      }
      final sequence = await _nextSequence();
      await _ensureCash(cashbox, command.amount.minorUnits);
      await _insertReceipt(operationId, payload, command.postedAtEpoch);
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'expense:$operationId',
              operationId: operationId,
              documentType: 'expense',
              cashboxCode: Value(cashbox),
              currencyCode: currency,
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: command.amount.minorUnits,
              discountTotalMinor: 0,
              netTotalMinor: command.amount.minorUnits,
              paidTotalMinor: 0,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
              note: Value(note),
            ),
          );
      await db
          .into(db.expenseEntries)
          .insert(
            ExpenseEntriesCompanion.insert(
              documentId: documentId,
              categoryId: command.categoryId,
              categoryCodeSnapshot: category.code,
              categoryNameSnapshot: category.name,
              cashboxCode: cashbox,
              amountMinor: command.amount.minorUnits,
              currencyCode: currency,
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              note: Value(note),
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _insertCashAndJournal(
        documentId: documentId,
        cashbox: cashbox,
        amount: command.amount.minorUnits,
        sequence: sequence,
        epoch: command.postedAtEpoch,
        cashKind: 'business_expense',
        debitRole: 'business_expense',
      );
      await _insertSummary(
        documentId,
        sequence,
        command,
        command.amount.minorUnits,
        'expense',
      );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return ExpensePostingResult(
        operationId: operationId,
        documentId: documentId,
        amount: command.amount,
        categoryCode: category.code,
        wasExisting: false,
      );
    });
  }

  Future<OwnerWithdrawalResult> postOwnerWithdrawal(
    OwnerWithdrawalCommand command,
  ) {
    _validateCommon(
      operationId: command.operationId,
      amount: command.amount,
      currencyCode: command.currencyCode,
      cashboxCode: command.cashboxCode,
      businessDate: command.businessDate,
      effectiveAtEpoch: command.effectiveAtEpoch,
      postedAtEpoch: command.postedAtEpoch,
      code: 'withdrawal_invalid',
    );
    final operationId = command.operationId.trim();
    final cashbox = command.cashboxCode.trim();
    final currency = command.currencyCode.trim().toUpperCase();
    final note = command.note?.trim() ?? '';
    final payload = [
      'owner_withdrawal',
      operationId,
      command.amount.minorUnits,
      currency,
      cashbox,
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
      note,
    ].join('|');
    return db.transaction(() async {
      final existing = await _findExisting(operationId, payload);
      if (existing != null) {
        return OwnerWithdrawalResult(
          operationId: operationId,
          documentId: existing,
          amount: command.amount,
          wasExisting: true,
        );
      }
      final sequence = await _nextSequence();
      await _ensureCash(cashbox, command.amount.minorUnits);
      await _insertReceipt(operationId, payload, command.postedAtEpoch);
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'owner-withdrawal:$operationId',
              operationId: operationId,
              documentType: 'owner_withdrawal',
              cashboxCode: Value(cashbox),
              currencyCode: currency,
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: command.amount.minorUnits,
              discountTotalMinor: 0,
              netTotalMinor: command.amount.minorUnits,
              paidTotalMinor: 0,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
              note: Value(note),
            ),
          );
      await db
          .into(db.ownerWithdrawals)
          .insert(
            OwnerWithdrawalsCompanion.insert(
              documentId: documentId,
              cashboxCode: cashbox,
              amountMinor: command.amount.minorUnits,
              currencyCode: currency,
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              note: Value(note),
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _insertCashAndJournal(
        documentId: documentId,
        cashbox: cashbox,
        amount: command.amount.minorUnits,
        sequence: sequence,
        epoch: command.postedAtEpoch,
        cashKind: 'owner_withdrawal',
        debitRole: 'owner_withdrawal',
      );
      await _insertSummary(
        documentId,
        sequence,
        command,
        command.amount.minorUnits,
        'owner_withdrawal',
      );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return OwnerWithdrawalResult(
        operationId: operationId,
        documentId: documentId,
        amount: command.amount,
        wasExisting: false,
      );
    });
  }

  Future<void> _insertSummary(
    int documentId,
    int sequence,
    Object command,
    int amount,
    String type,
  ) async {
    final (businessDate, effectiveAt, postedAt) = switch (command) {
      ExpensePostingCommand c => (
        c.businessDate,
        c.effectiveAtEpoch,
        c.postedAtEpoch,
      ),
      OwnerWithdrawalCommand c => (
        c.businessDate,
        c.effectiveAtEpoch,
        c.postedAtEpoch,
      ),
      _ => throw const DatabaseFailure('expense_command_invalid'),
    };
    await db
        .into(db.documentSummaries)
        .insert(
          DocumentSummariesCompanion.insert(
            externalId: '$type:$documentId',
            documentType: type,
            businessDate: businessDate,
            effectiveAtEpoch: effectiveAt,
            postingSequence: sequence,
            totalMinor: amount,
            status: 'posted',
          ),
        );
  }

  Future<void> _insertCashAndJournal({
    required int documentId,
    required String cashbox,
    required int amount,
    required int sequence,
    required int epoch,
    required String cashKind,
    required String debitRole,
  }) async {
    await db
        .into(db.cashEntries)
        .insert(
          CashEntriesCompanion.insert(
            documentId: documentId,
            cashboxCode: cashbox,
            deltaMinor: -amount,
            entryKind: cashKind,
            createdAtEpoch: epoch,
          ),
        );
    final current = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(cashbox))).getSingleOrNull();
    final next = (current?.balanceMinor ?? 0) - amount;
    if (next < 0) throw const InsufficientCashFailure();
    await db
        .into(db.cashBalances)
        .insertOnConflictUpdate(
          CashBalancesCompanion.insert(
            cashboxCode: cashbox,
            balanceMinor: next,
            sourceSequence: sequence,
          ),
        );
    final journalId = await db
        .into(db.journalEntries)
        .insert(
          JournalEntriesCompanion.insert(
            documentId: documentId,
            totalDebitMinor: amount,
            totalCreditMinor: amount,
            createdAtEpoch: epoch,
          ),
        );
    await db.batch((batch) {
      batch.insertAll(db.journalLines, [
        JournalLinesCompanion.insert(
          journalEntryId: journalId,
          lineNumber: 1,
          accountRole: debitRole,
          partyId: const Value.absent(),
          debitMinor: amount,
          creditMinor: 0,
        ),
        JournalLinesCompanion.insert(
          journalEntryId: journalId,
          lineNumber: 2,
          accountRole: 'cash',
          partyId: const Value.absent(),
          debitMinor: 0,
          creditMinor: amount,
        ),
      ]);
    });
  }

  Future<void> _ensureCash(String cashbox, int amount) async {
    final row = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(cashbox))).getSingleOrNull();
    if ((row?.balanceMinor ?? 0) < amount) {
      throw const InsufficientCashFailure();
    }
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

  Future<int?> _findExisting(String operationId, String payload) async {
    final row = await (db.select(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId))).getSingleOrNull();
    if (row == null) return null;
    if (row.payloadHash != payload ||
        row.status != 'committed' ||
        row.resultDocumentId == null) {
      throw IdempotencyConflictFailure(operationId);
    }
    return row.resultDocumentId;
  }

  Future<void> _insertReceipt(
    String operationId,
    String payload,
    int createdAtEpoch,
  ) async {
    await db
        .into(db.operationReceipts)
        .insert(
          OperationReceiptsCompanion.insert(
            operationId: operationId,
            payloadHash: payload,
            resultCode: 'posted_financial_operation',
            resultCount: 1,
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

  static void _validateCommon({
    required String operationId,
    required Money amount,
    required String currencyCode,
    required String cashboxCode,
    required int businessDate,
    required int effectiveAtEpoch,
    required int postedAtEpoch,
    required String code,
  }) {
    if (operationId.trim().isEmpty ||
        amount.minorUnits <= 0 ||
        amount.minorUnits > Money.maxMinorUnits ||
        currencyCode.trim().isEmpty ||
        cashboxCode.trim().isEmpty ||
        businessDate <= 0 ||
        effectiveAtEpoch < 0 ||
        postedAtEpoch < 0) {
      throw ValidationFailure(code);
    }
  }
}
