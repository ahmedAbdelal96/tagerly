import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../database/app_database.dart';
import 'opening_balance_contracts.dart';
import 'report_projection_repository.dart';

/// Atomic owner-confirmed opening balances. These facts are never disguised as
/// purchases, sales, funding, collections or profit-producing activity.
final class OpeningBalanceRepository {
  OpeningBalanceRepository(this.db);

  final AppDatabase db;

  Future<OpeningBalanceResult> postCash(OpeningCashCommand command) async {
    _validateIdentity(
      command.operationId,
      command.amount,
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
    );
    final operationId = command.operationId.trim();
    final payload = _cashPayload(command);
    return db.transaction(() async {
      final existing = await _existing(operationId, payload);
      if (existing != null) {
        return OpeningBalanceResult(
          operationId: operationId,
          documentId: existing.resultDocumentId,
          amount: command.amount,
          wasExisting: true,
          wasNoOp: existing.resultDocumentId == null,
        );
      }
      if (command.amount.isNegative) {
        throw const ValidationFailure('opening_cash_negative');
      }
      await _insertReceipt(operationId, payload, command.postedAtEpoch, 1);
      if (command.amount.isZero) {
        await _commitReceipt(
          operationId,
          command.postedAtEpoch,
          null,
          resultCode: 'opening_noop',
        );
        return OpeningBalanceResult(
          operationId: operationId,
          documentId: null,
          amount: command.amount,
          wasExisting: false,
          wasNoOp: true,
        );
      }
      final cashbox = command.cashboxCode.trim();
      final currency = command.currencyCode.trim().toUpperCase();
      if (cashbox.isEmpty || currency.isEmpty) {
        throw const ValidationFailure('opening_cash_identity_invalid');
      }
      if (await _openingScopeExists('cash', cashbox)) {
        throw const OpeningBalanceAlreadyRecordedFailure(
          'cashbox_already_opened',
        );
      }
      final documentId = await _insertDocument(
        operationId: operationId,
        type: 'opening_cash',
        cashboxCode: cashbox,
        currency: currency,
        businessDate: command.businessDate,
        effectiveAt: command.effectiveAtEpoch,
        postedAt: command.postedAtEpoch,
        total: command.amount.minorUnits,
      );
      await db
          .into(db.openingBalanceRecords)
          .insert(
            OpeningBalanceRecordsCompanion.insert(
              documentId: documentId,
              scopeType: 'cash',
              scopeKey: cashbox,
            ),
          );
      await db
          .into(db.openingCashEntries)
          .insert(
            OpeningCashEntriesCompanion.insert(
              documentId: documentId,
              cashboxCode: cashbox,
              amountMinor: command.amount.minorUnits,
              currencyCode: currency,
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await db
          .into(db.cashEntries)
          .insert(
            CashEntriesCompanion.insert(
              documentId: documentId,
              cashboxCode: cashbox,
              deltaMinor: command.amount.minorUnits,
              entryKind: 'opening_cash',
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      await _updateCash(
        cashbox,
        command.amount.minorUnits,
        await _documentSequence(documentId),
      );
      await _journal(
        documentId,
        command.amount.minorUnits,
        command.postedAtEpoch,
        const [
          _JournalLine('cash', true),
          _JournalLine('owner_capital', false),
        ],
      );
      await _summary(
        documentId,
        command.businessDate,
        command.effectiveAtEpoch,
        await _documentSequence(documentId),
        command.amount.minorUnits,
      );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return OpeningBalanceResult(
        operationId: operationId,
        documentId: documentId,
        amount: command.amount,
        wasExisting: false,
      );
    });
  }

  Future<OpeningBalanceResult> postStock(OpeningStockCommand command) async {
    if (command.lines.isEmpty) {
      throw const ValidationFailure('opening_stock_empty');
    }
    _validateIdentity(
      command.operationId,
      const Money(1),
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
    );
    final operationId = command.operationId.trim();
    final payload = _stockPayload(command);
    return db.transaction(() async {
      final existing = await _existing(operationId, payload);
      if (existing != null) {
        return OpeningBalanceResult(
          operationId: operationId,
          documentId: existing.resultDocumentId,
          amount: Money.zero,
          wasExisting: true,
        );
      }
      final location = await _resolveLocation(command.locationId);
      final currency = command.currencyCode.trim().toUpperCase();
      if (currency.isEmpty) {
        throw const ValidationFailure('opening_currency_invalid');
      }
      final prepared = await _prepareStockLines(command, location.id);
      for (final line in prepared) {
        if (await _openingScopeExists(
          'stock',
          '${line.productId}:${location.id}',
        )) {
          throw const OpeningBalanceAlreadyRecordedFailure(
            'product_location_already_opened',
          );
        }
      }
      final total = prepared.fold<int>(
        0,
        (sum, line) => _add(sum, line.valueMinor),
      );
      await _insertReceipt(
        operationId,
        payload,
        command.postedAtEpoch,
        prepared.length,
      );
      final documentId = await _insertDocument(
        operationId: operationId,
        type: 'opening_stock',
        locationId: location.id,
        currency: currency,
        businessDate: command.businessDate,
        effectiveAt: command.effectiveAtEpoch,
        postedAt: command.postedAtEpoch,
        total: total,
      );
      final sequence = await _documentSequence(documentId);
      final balances =
          await (db.select(db.stockBalances)..where(
                (t) =>
                    t.locationId.equals(location.id) &
                    t.productId.isIn(prepared.map((e) => e.productId)),
              ))
              .get();
      final byProduct = <int, StockBalance>{
        for (final row in balances) row.productId: row,
      };
      for (var index = 0; index < prepared.length; index++) {
        final line = prepared[index];
        final scope = '${line.productId}:${location.id}';
        await db
            .into(db.openingBalanceRecords)
            .insert(
              OpeningBalanceRecordsCompanion.insert(
                documentId: documentId,
                scopeType: 'stock',
                scopeKey: scope,
              ),
            );
        final lineId = await db
            .into(db.openingStockLines)
            .insert(
              OpeningStockLinesCompanion.insert(
                documentId: documentId,
                lineNumber: index + 1,
                sourceLineId: line.sourceLineId,
                productId: line.productId,
                locationId: location.id,
                unitCode: line.unitCode,
                conversionNumerator: line.numerator,
                conversionDenominator: line.denominator,
                quantityMilli: line.quantityMilli,
                baseQuantityMilli: line.baseQuantityMilli,
                acquisitionValueMinor: line.valueMinor,
                currencyCode: currency,
              ),
            );
        await db
            .into(db.inventoryMovements)
            .insert(
              InventoryMovementsCompanion.insert(
                documentId: documentId,
                openingStockLineId: Value(lineId),
                productId: line.productId,
                locationId: location.id,
                quantityDeltaMilli: line.baseQuantityMilli,
                carryingValueDeltaMinor: line.valueMinor,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        final prior = byProduct[line.productId];
        await db
            .into(db.stockBalances)
            .insertOnConflictUpdate(
              StockBalancesCompanion.insert(
                productId: line.productId,
                locationId: location.id,
                quantityMilli:
                    (prior?.quantityMilli ?? 0) + line.baseQuantityMilli,
                carryingCostMinor:
                    (prior?.carryingCostMinor ?? 0) + line.valueMinor,
                sourceSequence: sequence,
              ),
            );
      }
      await _journal(documentId, total, command.postedAtEpoch, const [
        _JournalLine('inventory', true),
        _JournalLine('owner_capital', false),
      ]);
      await _summary(
        documentId,
        command.businessDate,
        command.effectiveAtEpoch,
        sequence,
        total,
      );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return OpeningBalanceResult(
        operationId: operationId,
        documentId: documentId,
        amount: Money(total),
        wasExisting: false,
      );
    });
  }

  Future<OpeningBalanceResult> postParty(OpeningPartyCommand command) async {
    _validateIdentity(
      command.operationId,
      command.amount,
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
    );
    if (command.amount.isNegative || command.amount.isZero) {
      throw const ValidationFailure('opening_party_amount_invalid');
    }
    final operationId = command.operationId.trim();
    final payload = _partyPayload(command);
    return db.transaction(() async {
      final existing = await _existing(operationId, payload);
      if (existing != null) {
        return OpeningBalanceResult(
          operationId: operationId,
          documentId: existing.resultDocumentId,
          amount: command.amount,
          wasExisting: true,
        );
      }
      final party =
          await (db.select(db.catalogParties)..where(
                (t) => t.id.equals(command.partyId) & t.active.equals(true),
              ))
              .getSingleOrNull();
      if (party == null) throw const ValidationFailure('party_unavailable');
      final isCustomer =
          command.direction == OpeningPartyDirection.customerReceivable ||
          command.direction == OpeningPartyDirection.customerCredit;
      if (isCustomer && party.kind != 'customer' && party.kind != 'both' ||
          !isCustomer && party.kind != 'supplier' && party.kind != 'both') {
        throw const ValidationFailure('opening_party_kind_invalid');
      }
      final scope = '${command.partyId}';
      if (await _openingScopeExists('party', scope)) {
        throw const OpeningBalanceAlreadyRecordedFailure(
          'party_already_opened',
        );
      }
      final currency = command.currencyCode.trim().toUpperCase();
      if (currency.isEmpty) {
        throw const ValidationFailure('opening_currency_invalid');
      }
      await _insertReceipt(operationId, payload, command.postedAtEpoch, 1);
      final documentId = await _insertDocument(
        operationId: operationId,
        type: 'opening_party',
        customerId: isCustomer ? command.partyId : null,
        supplierId: isCustomer ? null : command.partyId,
        currency: currency,
        businessDate: command.businessDate,
        effectiveAt: command.effectiveAtEpoch,
        postedAt: command.postedAtEpoch,
        total: command.amount.minorUnits,
      );
      await db
          .into(db.openingBalanceRecords)
          .insert(
            OpeningBalanceRecordsCompanion.insert(
              documentId: documentId,
              scopeType: 'party',
              scopeKey: scope,
            ),
          );
      final direction = _directionCode(command.direction);
      await db
          .into(db.openingPartyEntries)
          .insert(
            OpeningPartyEntriesCompanion.insert(
              documentId: documentId,
              partyId: command.partyId,
              direction: direction,
              amountMinor: command.amount.minorUnits,
              currencyCode: currency,
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              createdAtEpoch: command.postedAtEpoch,
            ),
          );
      final sequence = await _documentSequence(documentId);
      if (isCustomer) {
        final receivable =
            command.direction == OpeningPartyDirection.customerReceivable
            ? command.amount.minorUnits
            : 0;
        final credit = command.direction == OpeningPartyDirection.customerCredit
            ? command.amount.minorUnits
            : 0;
        await db
            .into(db.customerEntries)
            .insert(
              CustomerEntriesCompanion.insert(
                documentId: documentId,
                partyId: command.partyId,
                receivableDeltaMinor: receivable,
                creditDeltaMinor: credit,
                entryKind: 'opening_balance',
                effectiveAtEpoch: command.effectiveAtEpoch,
                postingSequence: sequence,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateParty(
          command.partyId,
          receivable: receivable,
          credit: credit,
          sourceSequence: sequence,
        );
        await _journal(
          documentId,
          command.amount.minorUnits,
          command.postedAtEpoch,
          [
            _JournalLine(
              command.direction == OpeningPartyDirection.customerReceivable
                  ? 'customer_receivable'
                  : 'owner_capital',
              true,
              partyId:
                  command.direction == OpeningPartyDirection.customerReceivable
                  ? command.partyId
                  : null,
            ),
            _JournalLine(
              command.direction == OpeningPartyDirection.customerReceivable
                  ? 'owner_capital'
                  : 'customer_advance',
              false,
              partyId: command.direction == OpeningPartyDirection.customerCredit
                  ? command.partyId
                  : null,
            ),
          ],
        );
      } else {
        final payable =
            command.direction == OpeningPartyDirection.supplierPayable
            ? command.amount.minorUnits
            : 0;
        final advance =
            command.direction == OpeningPartyDirection.supplierAdvance
            ? command.amount.minorUnits
            : 0;
        await db
            .into(db.supplierEntries)
            .insert(
              SupplierEntriesCompanion.insert(
                documentId: documentId,
                partyId: command.partyId,
                payableDeltaMinor: payable,
                advanceDeltaMinor: advance,
                entryKind: 'opening_balance',
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateSupplier(
          command.partyId,
          payable: payable,
          advance: advance,
          sourceSequence: sequence,
        );
        await _journal(
          documentId,
          command.amount.minorUnits,
          command.postedAtEpoch,
          [
            _JournalLine(
              command.direction == OpeningPartyDirection.supplierPayable
                  ? 'owner_capital'
                  : 'supplier_advance',
              true,
              partyId:
                  command.direction == OpeningPartyDirection.supplierAdvance
                  ? command.partyId
                  : null,
            ),
            _JournalLine(
              command.direction == OpeningPartyDirection.supplierPayable
                  ? 'supplier_payable'
                  : 'owner_capital',
              false,
              partyId:
                  command.direction == OpeningPartyDirection.supplierPayable
                  ? command.partyId
                  : null,
            ),
          ],
        );
      }
      await _summary(
        documentId,
        command.businessDate,
        command.effectiveAtEpoch,
        sequence,
        command.amount.minorUnits,
      );
      await _commitReceipt(operationId, command.postedAtEpoch, documentId);
      return OpeningBalanceResult(
        operationId: operationId,
        documentId: documentId,
        amount: command.amount,
        wasExisting: false,
      );
    });
  }

  Future<OperationReceipt?> _existing(
    String operationId,
    String payload,
  ) async {
    final row = await (db.select(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId))).getSingleOrNull();
    if (row == null) return null;
    if (row.payloadHash != payload || row.status != 'committed') {
      throw IdempotencyConflictFailure(operationId);
    }
    return row;
  }

  Future<void> _insertReceipt(
    String operationId,
    String payload,
    int epoch,
    int count,
  ) async {
    await db
        .into(db.operationReceipts)
        .insert(
          OperationReceiptsCompanion.insert(
            operationId: operationId,
            payloadHash: payload,
            resultCode: 'posted_opening_balance',
            resultCount: count,
            status: 'pending',
            createdAtEpoch: epoch,
          ),
        );
  }

  Future<void> _commitReceipt(
    String operationId,
    int epoch,
    int? documentId, {
    String resultCode = 'posted_opening_balance',
  }) async {
    if (documentId != null) {
      await ReportProjectionRepository.applyDocument(db, documentId);
    }
    await (db.update(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operationId))).write(
      OperationReceiptsCompanion(
        resultCode: Value(resultCode),
        status: const Value('committed'),
        committedAtEpoch: Value(epoch),
        resultDocumentId: Value(documentId),
      ),
    );
  }

  Future<int> _insertDocument({
    required String operationId,
    required String type,
    int? supplierId,
    int? customerId,
    int? locationId,
    String? cashboxCode,
    required String currency,
    required int businessDate,
    required int effectiveAt,
    required int postedAt,
    required int total,
  }) async {
    return db
        .into(db.financialDocuments)
        .insert(
          FinancialDocumentsCompanion.insert(
            externalId: '$type:$operationId',
            operationId: operationId,
            documentType: type,
            supplierId: Value(supplierId),
            customerId: Value(customerId),
            locationId: Value(locationId),
            cashboxCode: Value(cashboxCode),
            currencyCode: currency,
            businessDate: businessDate,
            effectiveAtEpoch: effectiveAt,
            postingSequence: await _nextSequence(),
            grossTotalMinor: total,
            discountTotalMinor: 0,
            netTotalMinor: total,
            paidTotalMinor: 0,
            createdAtEpoch: postedAt,
            postedAtEpoch: postedAt,
          ),
        );
  }

  Future<void> _summary(
    int documentId,
    int date,
    int effective,
    int sequence,
    int total,
  ) async {
    await db
        .into(db.documentSummaries)
        .insert(
          DocumentSummariesCompanion.insert(
            externalId: 'opening:$documentId',
            documentType: 'opening',
            businessDate: date,
            effectiveAtEpoch: effective,
            postingSequence: sequence,
            totalMinor: total,
            status: 'posted',
          ),
        );
  }

  Future<void> _updateCash(String cashbox, int delta, int sequence) async {
    final current = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(cashbox))).getSingleOrNull();
    final next = (current?.balanceMinor ?? 0) + delta;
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
  }

  Future<void> _updateParty(
    int partyId, {
    required int receivable,
    required int credit,
    required int sourceSequence,
  }) async {
    final current = await (db.select(
      db.partyBalances,
    )..where((t) => t.partyId.equals(partyId))).getSingleOrNull();
    await db
        .into(db.partyBalances)
        .insertOnConflictUpdate(
          PartyBalancesCompanion.insert(
            partyId: Value(partyId),
            receivableMinor: Value(
              (current?.receivableMinor ?? 0) + receivable,
            ),
            payableMinor: Value(current?.payableMinor ?? 0),
            creditMinor: Value((current?.creditMinor ?? 0) + credit),
            supplierAdvanceMinor: Value(current?.supplierAdvanceMinor ?? 0),
            sourceSequence: sourceSequence,
          ),
        );
  }

  Future<void> _updateSupplier(
    int partyId, {
    required int payable,
    required int advance,
    required int sourceSequence,
  }) async {
    final current = await (db.select(
      db.partyBalances,
    )..where((t) => t.partyId.equals(partyId))).getSingleOrNull();
    await db
        .into(db.partyBalances)
        .insertOnConflictUpdate(
          PartyBalancesCompanion.insert(
            partyId: Value(partyId),
            receivableMinor: Value(current?.receivableMinor ?? 0),
            payableMinor: Value((current?.payableMinor ?? 0) + payable),
            creditMinor: Value(current?.creditMinor ?? 0),
            supplierAdvanceMinor: Value(
              (current?.supplierAdvanceMinor ?? 0) + advance,
            ),
            sourceSequence: sourceSequence,
          ),
        );
  }

  Future<void> _journal(
    int documentId,
    int amount,
    int epoch,
    List<_JournalLine> lines,
  ) async {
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
    await db.batch(
      (batch) => batch.insertAll(db.journalLines, [
        for (var index = 0; index < lines.length; index++)
          JournalLinesCompanion.insert(
            journalEntryId: journalId,
            lineNumber: index + 1,
            accountRole: lines[index].role,
            partyId: Value(lines[index].partyId),
            debitMinor: lines[index].debit ? amount : 0,
            creditMinor: lines[index].debit ? 0 : amount,
          ),
      ]),
    );
  }

  Future<bool> _openingScopeExists(String type, String key) async {
    final row =
        await (db.select(db.openingBalanceRecords)
              ..where((t) => t.scopeType.equals(type) & t.scopeKey.equals(key)))
            .getSingleOrNull();
    return row != null;
  }

  Future<CatalogStockLocation> _resolveLocation(int? locationId) async {
    final query = db.select(db.catalogStockLocations);
    final row = locationId == null
        ? await (query
                ..where((t) => t.active.equals(true) & t.isDefault.equals(true))
                ..limit(1))
              .getSingleOrNull()
        : await (query
                ..where((t) => t.active.equals(true) & t.id.equals(locationId)))
              .getSingleOrNull();
    if (row == null) throw const ValidationFailure('location_unavailable');
    return row;
  }

  Future<List<_PreparedOpeningStock>> _prepareStockLines(
    OpeningStockCommand command,
    int locationId,
  ) async {
    final ids = command.lines.map((line) => line.productId).toSet();
    final products = await (db.select(
      db.catalogProducts,
    )..where((t) => t.id.isIn(ids) & t.active.equals(true))).get();
    if (products.length != ids.length) {
      throw const ValidationFailure('product_unavailable');
    }
    final units = await (db.select(
      db.productUnits,
    )..where((t) => t.productId.isIn(ids) & t.active.equals(true))).get();
    final byUnit = <String, ProductUnit>{
      for (final unit in units) '${unit.productId}:${unit.unitCode}': unit,
    };
    final output = <_PreparedOpeningStock>[];
    final sourceIds = <String>{};
    final productIds = <int>{};
    for (final line in command.lines) {
      final source = line.sourceLineId.trim();
      final unit = byUnit['${line.productId}:${line.unitCode.trim()}'];
      if (source.isEmpty ||
          !sourceIds.add(source) ||
          !productIds.add(line.productId) ||
          unit == null ||
          line.quantity.isNegative ||
          line.quantity.isZero ||
          line.unitCost.isNegative ||
          line.unitCost.isZero) {
        throw const ValidationFailure('opening_stock_line_invalid');
      }
      final baseProduct =
          BigInt.from(line.quantity.milliUnits) *
          BigInt.from(unit.conversionNumerator);
      if (baseProduct % BigInt.from(unit.conversionDenominator) !=
          BigInt.zero) {
        throw const ValidationFailure('quantity_conversion_unrepresentable');
      }
      final base = baseProduct ~/ BigInt.from(unit.conversionDenominator);
      final valueProduct =
          BigInt.from(line.unitCost.minorUnits) *
          BigInt.from(line.quantity.milliUnits);
      if (valueProduct % BigInt.from(Quantity.scale) != BigInt.zero) {
        throw const ValidationFailure('opening_cost_unrepresentable');
      }
      final value = valueProduct ~/ BigInt.from(Quantity.scale);
      if (base <= BigInt.zero ||
          base > BigInt.from(Quantity.maxMilliUnits) ||
          value <= BigInt.zero ||
          value > BigInt.from(Money.maxMinorUnits)) {
        throw const ValidationFailure('opening_stock_cost_invalid');
      }
      output.add(
        _PreparedOpeningStock(
          source,
          line.productId,
          line.unitCode.trim(),
          unit.conversionNumerator,
          unit.conversionDenominator,
          line.quantity.milliUnits,
          base.toInt(),
          value.toInt(),
        ),
      );
    }
    return output;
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

  static void _validateIdentity(
    String operationId,
    Money amount,
    int date,
    int effective,
    int posted,
  ) {
    if (operationId.trim().isEmpty ||
        amount.minorUnits.abs() > Money.maxMinorUnits ||
        date <= 0 ||
        effective < 0 ||
        posted < 0) {
      throw const ValidationFailure('opening_identity_invalid');
    }
  }

  static String _cashPayload(OpeningCashCommand c) => [
    'opening_cash',
    c.cashboxCode.trim(),
    c.currencyCode.trim().toUpperCase(),
    c.amount.minorUnits,
    c.businessDate,
    c.effectiveAtEpoch,
    c.postedAtEpoch,
  ].join('|');
  static String _stockPayload(OpeningStockCommand c) => [
    'opening_stock',
    c.locationId ?? 'default',
    c.currencyCode.trim().toUpperCase(),
    c.businessDate,
    c.effectiveAtEpoch,
    c.postedAtEpoch,
    for (final l in c.lines)
      '${l.sourceLineId.trim()}:${l.productId}:${l.unitCode.trim()}:${l.quantity.milliUnits}:${l.unitCost.minorUnits}',
  ].join('|');
  static String _partyPayload(OpeningPartyCommand c) => [
    'opening_party',
    c.partyId,
    c.direction.name,
    c.amount.minorUnits,
    c.currencyCode.trim().toUpperCase(),
    c.businessDate,
    c.effectiveAtEpoch,
    c.postedAtEpoch,
  ].join('|');
  static String _directionCode(OpeningPartyDirection d) => switch (d) {
    OpeningPartyDirection.customerReceivable => 'customer_receivable',
    OpeningPartyDirection.customerCredit => 'customer_credit',
    OpeningPartyDirection.supplierPayable => 'supplier_payable',
    OpeningPartyDirection.supplierAdvance => 'supplier_advance',
  };
  static int _add(int left, int right) {
    final value = BigInt.from(left) + BigInt.from(right);
    if (value > BigInt.from(Money.maxMinorUnits)) {
      throw const ValidationFailure('financial_overflow');
    }
    return value.toInt();
  }
}

final class _PreparedOpeningStock {
  const _PreparedOpeningStock(
    this.sourceLineId,
    this.productId,
    this.unitCode,
    this.numerator,
    this.denominator,
    this.quantityMilli,
    this.baseQuantityMilli,
    this.valueMinor,
  );
  final String sourceLineId;
  final int productId;
  final String unitCode;
  final int numerator;
  final int denominator;
  final int quantityMilli;
  final int baseQuantityMilli;
  final int valueMinor;
}

final class _JournalLine {
  const _JournalLine(this.role, this.debit, {this.partyId});
  final String role;
  final bool debit;
  final int? partyId;
}
