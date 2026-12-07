import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart';
import 'backend_read_repository.dart';
import 'purchase_posting_contracts.dart';

/// Production purchase and supplier-cash posting boundary.
///
/// Each public method owns one Drift transaction. The repository stores the
/// entered commercial facts first, derives exact internal effects, then
/// updates rebuildable projections before marking the operation committed.
final class PurchasePostingRepository {
  PurchasePostingRepository(this.db)
    : _readRepository = BackendReadRepository(db);

  static const _maxSqliteInteger = 9223372036854775807;
  final AppDatabase db;
  final BackendReadRepository _readRepository;

  Future<PurchasePostingResult> postPurchase(
    PurchasePostingCommand command,
  ) async {
    final payload = _purchasePayload(command);
    _validatePurchaseIdentity(command);
    return db.transaction(() async {
      final existing = await _findExisting(command.operationId, payload);
      if (existing != null) {
        return PurchasePostingResult(
          operationId: command.operationId.trim(),
          documentId: existing,
          total: await _readDocumentTotal(existing),
          wasExisting: true,
        );
      }

      final supplier = await (db.select(
        db.catalogParties,
      )..where((t) => t.id.equals(command.supplierId))).getSingleOrNull();
      if (supplier == null ||
          !supplier.active ||
          (supplier.kind != 'supplier' && supplier.kind != 'both')) {
        throw const ValidationFailure('supplier_unavailable');
      }
      final location = await _resolveLocation(command.locationId);
      final prepared = await _prepareLines(command);
      final discountMinor = _discountAmount(command.discount, prepared);
      final discounts = _allocateDiscounts(prepared, discountMinor);
      final netTotal = _sumMoney(
        prepared.map((line) => line.grossAmount - Money(discounts[line.index])),
      );
      if (netTotal.isZero) {
        throw const ValidationFailure('purchase_net_zero_unsupported');
      }
      if (command.paidAmount.isNegative ||
          command.paidAmount.compareTo(netTotal) > 0) {
        throw const ValidationFailure('purchase_paid_amount_invalid');
      }
      final unpaid = netTotal - command.paidAmount;
      final cash = command.paidAmount.isZero
          ? null
          : await _cashBalance(command.cashboxCode.trim());
      if (cash != null && cash.balanceMinor < command.paidAmount.minorUnits) {
        throw const InsufficientCashFailure();
      }

      await _insertReceipt(
        operationId: command.operationId.trim(),
        payload: payload,
        count: prepared.length,
        createdAtEpoch: command.postedAtEpoch,
      );
      final postingSequence = await _nextPostingSequence();
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'purchase:${command.operationId.trim()}',
              operationId: command.operationId.trim(),
              documentType: 'purchase',
              supplierId: Value(command.supplierId),
              locationId: Value(location.id),
              cashboxCode: Value(command.cashboxCode.trim()),
              currencyCode: command.currencyCode.trim().toUpperCase(),
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: postingSequence,
              grossTotalMinor: prepared
                  .map((line) => line.grossAmount.minorUnits)
                  .fold(0, (a, b) => _checkedAdd(a, b)),
              discountTotalMinor: discountMinor,
              netTotalMinor: netTotal.minorUnits,
              paidTotalMinor: command.paidAmount.minorUnits,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
            ),
          );

      final productIds = prepared.map((line) => line.productId).toSet();
      final stockRows =
          await (db.select(db.stockBalances)..where(
                (t) =>
                    t.productId.isIn(productIds) &
                    t.locationId.equals(location.id),
              ))
              .get();
      final stockByProduct =
          <int, ({int quantityMilli, int carryingValueMinor})>{
            for (final row in stockRows)
              row.productId: (
                quantityMilli: row.quantityMilli,
                carryingValueMinor: row.carryingCostMinor,
              ),
          };
      for (final line in prepared) {
        final lineDiscount = Money(discounts[line.index]);
        final netAmount = line.grossAmount - lineDiscount;
        final purchaseLineId = await db
            .into(db.purchaseLines)
            .insert(
              PurchaseLinesCompanion.insert(
                documentId: documentId,
                lineNumber: line.index + 1,
                sourceLineId: line.sourceLineId,
                productId: line.productId,
                unitCode: line.unitCode,
                conversionNumerator: line.conversionNumerator,
                conversionDenominator: line.conversionDenominator,
                quantityMilli: line.quantity.milliUnits,
                bonusQuantityMilli: line.bonusQuantity.milliUnits,
                baseQuantityMilli: line.baseQuantityMilli,
                unitPriceMinor: line.unitPrice.minorUnits,
                grossAmountMinor: line.grossAmount.minorUnits,
                discountMinor: lineDiscount.minorUnits,
                netAmountMinor: netAmount.minorUnits,
                currencyCode: command.currencyCode.trim().toUpperCase(),
              ),
            );
        final prior =
            stockByProduct[line.productId] ??
            (quantityMilli: 0, carryingValueMinor: 0);
        stockByProduct[line.productId] = (
          quantityMilli: _checkedQuantityAddInt(
            prior.quantityMilli,
            line.baseQuantityMilli,
          ),
          carryingValueMinor: _checkedAdd(
            prior.carryingValueMinor,
            netAmount.minorUnits,
          ),
        );
        await db
            .into(db.inventoryMovements)
            .insert(
              InventoryMovementsCompanion.insert(
                documentId: documentId,
                purchaseLineId: Value(purchaseLineId),
                sourceLineId: Value(line.sourceLineId),
                productId: line.productId,
                locationId: location.id,
                quantityDeltaMilli: line.baseQuantityMilli,
                carryingValueDeltaMinor: netAmount.minorUnits,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        final conversionPrice = _baseUnitPrice(
          line.unitPrice.minorUnits,
          line.conversionNumerator,
          line.conversionDenominator,
        );
        await db
            .into(db.purchasePriceEvents)
            .insert(
              PurchasePriceEventsCompanion.insert(
                productId: line.productId,
                sourceOperationId: command.operationId.trim(),
                sourceLineId: line.sourceLineId,
                unitCode: line.unitCode,
                currencyCode: command.currencyCode.trim().toUpperCase(),
                conversionNumerator: Value(line.conversionNumerator),
                conversionDenominator: Value(line.conversionDenominator),
                baseUnitPriceNumeratorMinor: Value(conversionPrice.$1),
                baseUnitPriceDenominator: Value(conversionPrice.$2),
                isCommercial: const Value(true),
                actualUnitPriceMinor: line.unitPrice.minorUnits,
                lineNetAmountMinor: netAmount.minorUnits,
                receivedQuantityMilli: line.quantity.milliUnits,
                businessDate: command.businessDate,
                effectiveAtEpoch: command.effectiveAtEpoch,
                postingSequence: postingSequence,
                postedAtEpoch: command.postedAtEpoch,
              ),
            );
      }
      for (final entry in stockByProduct.entries) {
        await db
            .into(db.stockBalances)
            .insertOnConflictUpdate(
              StockBalancesCompanion.insert(
                productId: entry.key,
                locationId: location.id,
                quantityMilli: entry.value.quantityMilli,
                carryingCostMinor: entry.value.carryingValueMinor,
                sourceSequence: postingSequence,
              ),
            );
      }

      if (unpaid.isPositive) {
        await db
            .into(db.supplierEntries)
            .insert(
              SupplierEntriesCompanion.insert(
                documentId: documentId,
                partyId: command.supplierId,
                payableDeltaMinor: unpaid.minorUnits,
                advanceDeltaMinor: 0,
                entryKind: 'purchase',
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
      }
      await _updateSupplierBalance(
        partyId: command.supplierId,
        payableDelta: unpaid.minorUnits,
        advanceDelta: 0,
        sourceSequence: postingSequence,
      );
      if (command.paidAmount.isPositive) {
        await db
            .into(db.cashEntries)
            .insert(
              CashEntriesCompanion.insert(
                documentId: documentId,
                cashboxCode: command.cashboxCode.trim(),
                deltaMinor: -command.paidAmount.minorUnits,
                entryKind: 'purchase_payment',
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateCashBalance(
          cashboxCode: command.cashboxCode.trim(),
          deltaMinor: -command.paidAmount.minorUnits,
          sourceSequence: postingSequence,
        );
      }

      final journalLines = <_JournalLine>[
        _JournalLine('inventory', netTotal.minorUnits, 0),
      ];
      journalLines.add(
        _JournalLine(
          'supplier_payable',
          0,
          netTotal.minorUnits,
          partyId: command.supplierId,
        ),
      );
      if (command.paidAmount.isPositive) {
        journalLines.add(
          _JournalLine(
            'supplier_payable',
            command.paidAmount.minorUnits,
            0,
            partyId: command.supplierId,
          ),
        );
        journalLines.add(
          _JournalLine('cash', 0, command.paidAmount.minorUnits),
        );
      }
      await _insertJournal(documentId, journalLines, command.postedAtEpoch);
      await db
          .into(db.documentSummaries)
          .insert(
            DocumentSummariesCompanion.insert(
              externalId: 'purchase:${command.operationId.trim()}',
              documentType: 'purchase',
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: postingSequence,
              partyId: Value(command.supplierId),
              totalMinor: netTotal.minorUnits,
              status: 'posted',
            ),
          );
      for (final productId in productIds) {
        await _readRepository.refreshLatestPurchasePriceProjection(productId);
      }
      await (db.update(
        db.operationReceipts,
      )..where((t) => t.operationId.equals(command.operationId.trim()))).write(
        OperationReceiptsCompanion(
          status: const Value('committed'),
          committedAtEpoch: Value(command.postedAtEpoch),
          resultDocumentId: Value(documentId),
        ),
      );
      return PurchasePostingResult(
        operationId: command.operationId.trim(),
        documentId: documentId,
        total: netTotal,
        wasExisting: false,
      );
    });
  }

  Future<SupplierPaymentResult> postSupplierPayment(
    SupplierPaymentCommand command,
  ) async {
    final operationId = command.operationId.trim();
    final payload = _paymentPayload(command);
    if (operationId.isEmpty ||
        command.amount.isNegative ||
        command.amount.isZero) {
      throw const ValidationFailure('supplier_payment_invalid');
    }
    return db.transaction(() async {
      final existing = await _findExisting(operationId, payload);
      if (existing != null) {
        return SupplierPaymentResult(
          operationId: operationId,
          documentId: existing,
          amount: command.amount,
          wasExisting: true,
        );
      }
      final supplier = await (db.select(
        db.catalogParties,
      )..where((t) => t.id.equals(command.supplierId))).getSingleOrNull();
      if (supplier == null ||
          !supplier.active ||
          (supplier.kind != 'supplier' && supplier.kind != 'both')) {
        throw const ValidationFailure('supplier_unavailable');
      }
      final cashbox = command.cashboxCode.trim();
      final cash = await _cashBalance(cashbox);
      if (cash.balanceMinor < command.amount.minorUnits) {
        throw const InsufficientCashFailure();
      }
      final balance = await (db.select(
        db.partyBalances,
      )..where((t) => t.partyId.equals(command.supplierId))).getSingleOrNull();
      final payable = balance?.payableMinor ?? 0;
      final settled = payable < command.amount.minorUnits
          ? payable
          : command.amount.minorUnits;
      final advance = command.amount.minorUnits - settled;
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
              externalId: 'supplier-payment:$operationId',
              operationId: operationId,
              documentType: 'supplier_payment',
              supplierId: Value(command.supplierId),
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
            ),
          );
      await db
          .into(db.supplierEntries)
          .insert(
            SupplierEntriesCompanion.insert(
              documentId: documentId,
              partyId: command.supplierId,
              payableDeltaMinor: -settled,
              advanceDeltaMinor: advance,
              entryKind: 'supplier_payment',
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _updateSupplierBalance(
        partyId: command.supplierId,
        payableDelta: -settled,
        advanceDelta: advance,
        sourceSequence: sequence,
      );
      await db
          .into(db.cashEntries)
          .insert(
            CashEntriesCompanion.insert(
              documentId: documentId,
              cashboxCode: cashbox,
              deltaMinor: -command.amount.minorUnits,
              entryKind: 'supplier_payment',
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _updateCashBalance(
        cashboxCode: cashbox,
        deltaMinor: -command.amount.minorUnits,
        sourceSequence: sequence,
      );
      final lines = <_JournalLine>[
        if (settled > 0)
          _JournalLine(
            'supplier_payable',
            settled,
            0,
            partyId: command.supplierId,
          ),
        if (advance > 0)
          _JournalLine(
            'supplier_advance',
            advance,
            0,
            partyId: command.supplierId,
          ),
        _JournalLine('cash', 0, command.amount.minorUnits),
      ];
      await _insertJournal(documentId, lines, command.postedAtEpoch);
      await db
          .into(db.documentSummaries)
          .insert(
            DocumentSummariesCompanion.insert(
              externalId: 'supplier-payment:$operationId',
              documentType: 'supplier_payment',
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              partyId: Value(command.supplierId),
              totalMinor: command.amount.minorUnits,
              status: 'posted',
            ),
          );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return SupplierPaymentResult(
        operationId: operationId,
        documentId: documentId,
        amount: command.amount,
        wasExisting: false,
      );
    });
  }

  Future<CashFundingResult> postCashFunding(CashFundingCommand command) async {
    final operationId = command.operationId.trim();
    final cashbox = command.cashboxCode.trim();
    final payload = _fundingPayload(command);
    if (operationId.isEmpty ||
        cashbox.isEmpty ||
        command.amount.isNegative ||
        command.amount.isZero) {
      throw const ValidationFailure('cash_funding_invalid');
    }
    return db.transaction(() async {
      final existing = await _findExisting(operationId, payload);
      if (existing != null) {
        return CashFundingResult(
          operationId: operationId,
          documentId: existing,
          amount: command.amount,
          wasExisting: true,
        );
      }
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
              externalId: 'cash-funding:$operationId',
              operationId: operationId,
              documentType: 'cash_funding',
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
            ),
          );
      await db
          .into(db.cashEntries)
          .insert(
            CashEntriesCompanion.insert(
              documentId: documentId,
              cashboxCode: cashbox,
              deltaMinor: command.amount.minorUnits,
              entryKind: 'cash_funding',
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
        _JournalLine(
          command.source == CashFundingSource.ownerCapital
              ? 'owner_capital'
              : 'borrowing',
          0,
          command.amount.minorUnits,
        ),
      ], command.postedAtEpoch);
      await db
          .into(db.documentSummaries)
          .insert(
            DocumentSummariesCompanion.insert(
              externalId: 'cash-funding:$operationId',
              documentType: 'cash_funding',
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              totalMinor: command.amount.minorUnits,
              status: 'posted',
            ),
          );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return CashFundingResult(
        operationId: operationId,
        documentId: documentId,
        amount: command.amount,
        wasExisting: false,
      );
    });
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

  Future<Money> _readDocumentTotal(int documentId) async {
    final row = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(documentId))).getSingleOrNull();
    if (row == null) throw const DatabaseFailure('operation_result_missing');
    return Money(row.netTotalMinor);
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

  Future<void> _commitReceipt(String operationId, int epoch, int documentId) {
    return (db.update(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId))).write(
      OperationReceiptsCompanion(
        status: const Value('committed'),
        committedAtEpoch: Value(epoch),
        resultDocumentId: Value(documentId),
      ),
    );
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

  Future<void> _updateSupplierBalance({
    required int partyId,
    required int payableDelta,
    required int advanceDelta,
    required int sourceSequence,
  }) async {
    final current = await (db.select(
      db.partyBalances,
    )..where((t) => t.partyId.equals(partyId))).getSingleOrNull();
    final payable = _checkedAdd(current?.payableMinor ?? 0, payableDelta);
    final credit = current?.creditMinor ?? 0;
    final supplierAdvance = _checkedAdd(
      current?.supplierAdvanceMinor ?? 0,
      advanceDelta,
    );
    if (payable < 0 || credit < 0 || supplierAdvance < 0) {
      throw const DatabaseFailure('supplier_balance_invalid');
    }
    await db
        .into(db.partyBalances)
        .insertOnConflictUpdate(
          PartyBalancesCompanion.insert(
            partyId: Value(partyId),
            receivableMinor: Value(current?.receivableMinor ?? 0),
            payableMinor: Value(payable),
            creditMinor: Value(credit),
            supplierAdvanceMinor: Value(supplierAdvance),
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

  Future<int> _nextPostingSequence() async {
    final row = await db
        .customSelect(
          'SELECT COALESCE(MAX(posting_sequence), 0) + 1 AS next_sequence '
          'FROM financial_documents',
          readsFrom: {db.financialDocuments},
        )
        .getSingle();
    final value = row.data['next_sequence'] as int;
    if (value <= 0 || value > _maxSqliteInteger) {
      throw const ValidationFailure('posting_sequence_overflow');
    }
    return value;
  }

  Future<List<_PreparedLine>> _prepareLines(
    PurchasePostingCommand command,
  ) async {
    final productIds = command.lines.map((line) => line.productId).toSet();
    final rows =
        await (db.select(db.productUnits)..where(
              (t) => t.productId.isIn(productIds) & t.active.equals(true),
            ))
            .get();
    final units = <String, ProductUnit>{
      for (final row in rows) '${row.productId}:${row.unitCode}': row,
    };
    final products = await (db.select(
      db.catalogProducts,
    )..where((t) => t.id.isIn(productIds) & t.active.equals(true))).get();
    final activeProducts = products.map((product) => product.id).toSet();
    final prepared = <_PreparedLine>[];
    for (var index = 0; index < command.lines.length; index++) {
      final line = command.lines[index];
      final sourceLineId = line.sourceLineId.trim();
      final unitCode = line.unitCode.trim();
      if (sourceLineId.isEmpty || !activeProducts.contains(line.productId)) {
        throw const ValidationFailure('product_unavailable');
      }
      if (line.quantity.isZero ||
          line.quantity.isNegative ||
          line.bonusQuantity.isNegative ||
          line.unitPrice.isNegative ||
          line.unitPrice.isZero) {
        throw const ValidationFailure('purchase_line_invalid');
      }
      final unit = units['${line.productId}:$unitCode'];
      if (unit == null) throw const ValidationFailure('unit_unavailable');
      final totalQuantity = _checkedQuantityAdd(
        line.quantity,
        line.bonusQuantity,
      );
      final baseQuantity = _convertQuantity(
        totalQuantity,
        unit.conversionNumerator,
        unit.conversionDenominator,
      );
      final grossProduct =
          BigInt.from(line.unitPrice.minorUnits) *
          BigInt.from(line.quantity.milliUnits);
      final scale = BigInt.from(Quantity.scale);
      if (grossProduct % scale != BigInt.zero) {
        throw const ValidationFailure('line_amount_unrepresentable');
      }
      final gross = grossProduct ~/ scale;
      if (gross > BigInt.from(Money.maxMinorUnits)) {
        throw const ValidationFailure('purchase_total_overflow');
      }
      prepared.add(
        _PreparedLine(
          index: index,
          sourceLineId: sourceLineId,
          productId: line.productId,
          unitCode: unitCode,
          quantity: line.quantity,
          bonusQuantity: line.bonusQuantity,
          conversionNumerator: unit.conversionNumerator,
          conversionDenominator: unit.conversionDenominator,
          baseQuantityMilli: baseQuantity,
          unitPrice: line.unitPrice,
          grossAmount: Money(gross.toInt()),
        ),
      );
    }
    final ids = prepared.map((line) => line.sourceLineId).toSet();
    if (ids.length != prepared.length) {
      throw const ValidationFailure('purchase_line_identity_conflict');
    }
    return prepared;
  }

  int _discountAmount(PurchaseDiscount discount, List<_PreparedLine> lines) {
    final gross = lines.fold(
      0,
      (sum, line) => _checkedAdd(sum, line.grossAmount.minorUnits),
    );
    return switch (discount) {
      NoPurchaseDiscount() => 0,
      FixedPurchaseDiscount(:final amount) => _validateDiscount(
        amount.minorUnits,
        gross,
      ),
      PercentagePurchaseDiscount(:final basisPoints) => _percentageDiscount(
        basisPoints,
        gross,
      ),
    };
  }

  int _validateDiscount(int discount, int gross) {
    if (discount < 0 || discount > gross) {
      throw const ValidationFailure('purchase_discount_invalid');
    }
    return discount;
  }

  int _percentageDiscount(int basisPoints, int gross) {
    if (basisPoints < 0 || basisPoints > 10000) {
      throw const ValidationFailure('purchase_discount_invalid');
    }
    final amount =
        BigInt.from(gross) * BigInt.from(basisPoints) ~/ BigInt.from(10000);
    if (amount > BigInt.from(Money.maxMinorUnits)) {
      throw const ValidationFailure('purchase_discount_overflow');
    }
    return amount.toInt();
  }

  List<int> _allocateDiscounts(List<_PreparedLine> lines, int discount) {
    if (discount == 0) return List<int>.filled(lines.length, 0);
    final gross = lines.fold(
      0,
      (sum, line) => _checkedAdd(sum, line.grossAmount.minorUnits),
    );
    final result = List<int>.filled(lines.length, 0);
    final remainders = <(int, BigInt)>[];
    var allocated = 0;
    for (final line in lines) {
      final numerator =
          BigInt.from(line.grossAmount.minorUnits) * BigInt.from(discount);
      final quotient = numerator ~/ BigInt.from(gross);
      result[line.index] = quotient.toInt();
      allocated = _checkedAdd(allocated, quotient.toInt());
      remainders.add((line.index, numerator % BigInt.from(gross)));
    }
    remainders.sort((a, b) {
      final remainderOrder = b.$2.compareTo(a.$2);
      return remainderOrder == 0 ? a.$1.compareTo(b.$1) : remainderOrder;
    });
    for (var i = 0; i < discount - allocated; i++) {
      result[remainders[i].$1]++;
    }
    return result;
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

  static (int, int) _baseUnitPrice(int price, int numerator, int denominator) {
    final value = BigInt.from(price) * BigInt.from(denominator);
    final unitDenominator = BigInt.from(numerator);
    if (value > BigInt.from(_maxSqliteInteger) ||
        unitDenominator > BigInt.from(_maxSqliteInteger)) {
      throw const ValidationFailure('purchase_price_overflow');
    }
    return (value.toInt(), unitDenominator.toInt());
  }

  static Quantity _checkedQuantityAdd(Quantity left, Quantity right) {
    final value = BigInt.from(left.milliUnits) + BigInt.from(right.milliUnits);
    if (value > BigInt.from(Quantity.maxMilliUnits)) {
      throw const ValidationFailure('quantity_overflow');
    }
    return Quantity(value.toInt());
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
    if (value.abs() > BigInt.from(_maxSqliteInteger)) {
      throw const ValidationFailure('financial_overflow');
    }
    return value.toInt();
  }

  static Money _sumMoney(Iterable<Money> values) =>
      Money(values.fold(0, (sum, value) => _checkedAdd(sum, value.minorUnits)));

  static void _validatePurchaseIdentity(PurchasePostingCommand command) {
    if (command.operationId.trim().isEmpty ||
        command.lines.isEmpty ||
        command.currencyCode.trim().isEmpty ||
        command.cashboxCode.trim().isEmpty) {
      throw const ValidationFailure('purchase_identity_required');
    }
    if (command.businessDate < 0 ||
        command.effectiveAtEpoch < 0 ||
        command.postedAtEpoch < 0) {
      throw const ValidationFailure('purchase_date_invalid');
    }
  }

  static String _purchasePayload(PurchasePostingCommand command) {
    final discount = switch (command.discount) {
      NoPurchaseDiscount() => 'none',
      FixedPurchaseDiscount(:final amount) => 'fixed:${amount.minorUnits}',
      PercentagePurchaseDiscount(:final basisPoints) => 'percent:$basisPoints',
    };
    return [
      'purchase',
      command.supplierId,
      command.locationId ?? 'default',
      command.currencyCode.trim().toUpperCase(),
      command.cashboxCode.trim(),
      command.paidAmount.minorUnits,
      discount,
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
      for (final line in command.lines)
        [
          line.sourceLineId.trim(),
          line.productId,
          line.unitCode.trim(),
          line.quantity.milliUnits,
          line.bonusQuantity.milliUnits,
          line.unitPrice.minorUnits,
        ].join(':'),
    ].join('|');
  }

  static String _paymentPayload(SupplierPaymentCommand command) => [
    'supplier_payment',
    command.supplierId,
    command.amount.minorUnits,
    command.currencyCode.trim().toUpperCase(),
    command.cashboxCode.trim(),
    command.businessDate,
    command.effectiveAtEpoch,
    command.postedAtEpoch,
  ].join('|');

  static String _fundingPayload(CashFundingCommand command) => [
    'cash_funding',
    command.amount.minorUnits,
    command.source.name,
    command.currencyCode.trim().toUpperCase(),
    command.cashboxCode.trim(),
    command.businessDate,
    command.effectiveAtEpoch,
    command.postedAtEpoch,
  ].join('|');
}

final class _PreparedLine {
  const _PreparedLine({
    required this.index,
    required this.sourceLineId,
    required this.productId,
    required this.unitCode,
    required this.quantity,
    required this.bonusQuantity,
    required this.conversionNumerator,
    required this.conversionDenominator,
    required this.baseQuantityMilli,
    required this.unitPrice,
    required this.grossAmount,
  });

  final int index;
  final String sourceLineId;
  final int productId;
  final String unitCode;
  final Quantity quantity;
  final Quantity bonusQuantity;
  final int conversionNumerator;
  final int conversionDenominator;
  final int baseQuantityMilli;
  final Money unitPrice;
  final Money grossAmount;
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
