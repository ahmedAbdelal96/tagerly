import 'package:drift/drift.dart';

import '../../core/errors/app_error.dart';
import '../../core/money/money.dart';
import '../../core/money/moving_weighted_average.dart';
import '../database/app_database.dart';
import 'report_projection_repository.dart';
import 'return_posting_contracts.dart';

/// Atomic posting boundary for supplier and customer returns.
///
/// Prices, discounts and historical costs are read from the linked source
/// lines. The command deliberately has no price fields, so a caller cannot
/// replace the commercial facts during a return.
final class ReturnPostingRepository {
  ReturnPostingRepository(this.db);

  final AppDatabase db;

  Future<ReturnPreview> previewPurchaseReturn(
    PurchaseReturnCommand command,
  ) async {
    _validatePurchaseCommand(command);
    final prepared = await _preparePurchase(command);
    return ReturnPreview(
      token: prepared.token,
      total: Money(prepared.total),
      carryingValue: Money(prepared.carrying),
      locationId: prepared.locationId,
      lineCount: prepared.lines.length,
    );
  }

  Future<ReturnPreview> previewCustomerReturn(
    CustomerReturnCommand command,
  ) async {
    _validateCustomerCommand(command);
    final prepared = await _prepareCustomer(command);
    return ReturnPreview(
      token: prepared.token,
      total: Money(prepared.total),
      carryingValue: Money(prepared.reversedCost),
      locationId: prepared.locationId,
      lineCount: prepared.lines.length,
    );
  }

  Future<ReturnPostingResult> postPurchaseReturn(
    PurchaseReturnCommand command,
  ) async {
    _validatePurchaseCommand(command);
    final payload = _purchasePayload(command);
    return db.transaction(() async {
      final existing = await _findExisting(command.operationId, payload);
      if (existing != null) {
        return _existingResult(command.operationId, existing);
      }
      final prepared = await _preparePurchase(command);
      _checkPreview(command.previewToken, prepared.token);
      if (command.settlement == SupplierReturnSettlement.cashRefund &&
          !prepared.allSourcesPaid) {
        throw const ReturnPolicyFailure(
          'supplier_return_cash_refund_requires_paid_purchase',
        );
      }
      await _insertReceipt(
        command.operationId,
        payload,
        prepared.lines.length,
        command.postedAtEpoch,
      );
      final sequence = await _nextSequence();
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'purchase-return:${command.operationId.trim()}',
              operationId: command.operationId.trim(),
              documentType: 'purchase_return',
              supplierId: Value(command.supplierId),
              locationId: Value(prepared.locationId),
              cashboxCode: Value(command.cashboxCode.trim()),
              currencyCode: command.currencyCode.trim().toUpperCase(),
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: prepared.total,
              discountTotalMinor: 0,
              netTotalMinor: prepared.total,
              paidTotalMinor:
                  command.settlement == SupplierReturnSettlement.cashRefund
                  ? prepared.total
                  : 0,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
            ),
          );
      final stock = await _stockMap(
        prepared.lines.map((e) => e.productId),
        prepared.locationId,
      );
      final insertedLines = <({int id, _PurchasePrepared line})>[];
      for (var i = 0; i < prepared.lines.length; i++) {
        final line = prepared.lines[i];
        final id = await db
            .into(db.purchaseReturnLines)
            .insert(
              PurchaseReturnLinesCompanion.insert(
                documentId: documentId,
                lineNumber: i + 1,
                returnLineId: line.returnLineId,
                sourcePurchaseLineId: line.sourceLineId,
                productId: line.productId,
                unitCode: line.unitCode,
                conversionNumerator: line.numerator,
                conversionDenominator: line.denominator,
                quantityMilli: line.quantityMilli,
                bonusQuantityMilli: line.bonusMilli,
                baseQuantityMilli: line.baseMilli,
                originalUnitPriceMinor: line.originalUnitPrice,
                originalDiscountMinor: line.originalDiscount,
                originalNetAmountMinor: line.originalNet,
                settlementMinor: line.settlement,
                carryingValueMinor: line.carrying,
                currencyCode: line.currency,
              ),
            );
        insertedLines.add((id: id, line: line));
        final current =
            stock[line.productId] ?? (quantityMilli: 0, carryingValueMinor: 0);
        stock[line.productId] = (
          quantityMilli: current.quantityMilli - line.baseMilli,
          carryingValueMinor: current.carryingValueMinor - line.carrying,
        );
        await db
            .into(db.inventoryMovements)
            .insert(
              InventoryMovementsCompanion.insert(
                documentId: documentId,
                purchaseReturnLineId: Value(id),
                sourceLineId: Value('purchase-return:${line.returnLineId}'),
                productId: line.productId,
                locationId: prepared.locationId,
                quantityDeltaMilli: -line.baseMilli,
                carryingValueDeltaMinor: -line.carrying,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
      }
      await _writeStock(stock, prepared.locationId, sequence);
      final sourceDocuments = prepared.lines
          .map((e) => e.sourceDocumentId)
          .toSet();
      for (final sourceId in sourceDocuments) {
        await db
            .into(db.documentLinks)
            .insert(
              DocumentLinksCompanion.insert(
                sourceDocumentId: sourceId,
                relatedDocumentId: documentId,
                linkKind: 'purchase_return',
              ),
            );
      }
      final payable = await _partyBalance(command.supplierId);
      final reduction = _min(prepared.total, payable?.payableMinor ?? 0);
      final supplierAdvance = prepared.total - reduction;
      if (command.settlement == SupplierReturnSettlement.supplierCredit) {
        await db
            .into(db.supplierEntries)
            .insert(
              SupplierEntriesCompanion.insert(
                documentId: documentId,
                partyId: command.supplierId,
                payableDeltaMinor: -reduction,
                advanceDeltaMinor: supplierAdvance,
                entryKind: 'purchase_return',
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateSupplierBalance(
          command.supplierId,
          -reduction,
          supplierAdvance,
          sequence,
        );
      } else {
        await db
            .into(db.cashEntries)
            .insert(
              CashEntriesCompanion.insert(
                documentId: documentId,
                cashboxCode: command.cashboxCode.trim(),
                deltaMinor: prepared.total,
                entryKind: 'supplier_return_cash_refund',
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateCash(command.cashboxCode.trim(), prepared.total, sequence);
      }
      final journal = <_JournalLine>[];
      if (command.settlement == SupplierReturnSettlement.supplierCredit) {
        if (reduction > 0) {
          journal.add(
            _JournalLine(
              'supplier_payable',
              reduction,
              0,
              partyId: command.supplierId,
            ),
          );
        }
        if (supplierAdvance > 0) {
          journal.add(
            _JournalLine(
              'supplier_advance',
              supplierAdvance,
              0,
              partyId: command.supplierId,
            ),
          );
        }
      } else {
        journal.add(_JournalLine('cash', prepared.total, 0));
      }
      journal.add(_JournalLine('inventory', 0, prepared.carrying));
      await _insertJournal(documentId, journal, command.postedAtEpoch);
      await _insertSummary(
        documentId,
        'purchase_return',
        command.supplierId,
        prepared.total,
        command.businessDate,
        sequence,
      );
      await _commitReceipt(
        command.operationId,
        command.postedAtEpoch,
        documentId,
      );
      return ReturnPostingResult(
        operationId: command.operationId.trim(),
        documentId: documentId,
        total: Money(prepared.total),
        carryingValue: Money(prepared.carrying),
        wasExisting: false,
      );
    });
  }

  Future<ReturnPostingResult> postCustomerReturn(
    CustomerReturnCommand command,
  ) async {
    _validateCustomerCommand(command);
    final payload = _customerPayload(command);
    return db.transaction(() async {
      final existing = await _findExisting(command.operationId, payload);
      if (existing != null) {
        return _existingResult(command.operationId, existing);
      }
      final prepared = await _prepareCustomer(command);
      _checkPreview(command.previewToken, prepared.token);
      if (command.settlement == CustomerReturnSettlement.cashRefund &&
          !prepared.allSourcesPaid) {
        throw const ReturnPolicyFailure(
          'customer_return_cash_refund_requires_paid_sale',
        );
      }
      if (command.settlement == CustomerReturnSettlement.accountCredit &&
          prepared.customerId == null) {
        throw const ValidationFailure('return_customer_required');
      }
      if (command.settlement == CustomerReturnSettlement.cashRefund &&
          (await _cash(command.cashboxCode.trim())) < prepared.total) {
        throw const InsufficientCashFailure();
      }
      await _insertReceipt(
        command.operationId,
        payload,
        prepared.lines.length,
        command.postedAtEpoch,
      );
      final sequence = await _nextSequence();
      final documentId = await db
          .into(db.financialDocuments)
          .insert(
            FinancialDocumentsCompanion.insert(
              externalId: 'sale-return:${command.operationId.trim()}',
              operationId: command.operationId.trim(),
              documentType: 'sale_return',
              customerId: Value(prepared.customerId),
              locationId: Value(prepared.locationId),
              cashboxCode: Value(command.cashboxCode.trim()),
              currencyCode: command.currencyCode.trim().toUpperCase(),
              businessDate: command.businessDate,
              effectiveAtEpoch: command.effectiveAtEpoch,
              postingSequence: sequence,
              grossTotalMinor: prepared.total,
              discountTotalMinor: 0,
              netTotalMinor: prepared.total,
              paidTotalMinor:
                  command.settlement == CustomerReturnSettlement.cashRefund
                  ? prepared.total
                  : 0,
              createdAtEpoch: command.postedAtEpoch,
              postedAtEpoch: command.postedAtEpoch,
            ),
          );
      final stock = await _stockMap(
        prepared.lines.map((e) => e.productId),
        prepared.locationId,
      );
      for (var i = 0; i < prepared.lines.length; i++) {
        final line = prepared.lines[i];
        final id = await db
            .into(db.saleReturnLines)
            .insert(
              SaleReturnLinesCompanion.insert(
                documentId: documentId,
                lineNumber: i + 1,
                returnLineId: line.returnLineId,
                sourceSaleLineId: line.sourceLineId,
                productId: line.productId,
                unitCode: line.unitCode,
                conversionNumerator: line.numerator,
                conversionDenominator: line.denominator,
                quantityMilli: line.quantityMilli,
                baseQuantityMilli: line.baseMilli,
                originalUnitPriceMinor: line.originalUnitPrice,
                originalDiscountMinor: line.originalDiscount,
                originalNetAmountMinor: line.originalNet,
                settlementMinor: line.settlement,
                reversedCostMinor: line.reversedCost,
                currencyCode: line.currency,
              ),
            );
        final current =
            stock[line.productId] ?? (quantityMilli: 0, carryingValueMinor: 0);
        stock[line.productId] = (
          quantityMilli: current.quantityMilli + line.baseMilli,
          carryingValueMinor: current.carryingValueMinor + line.reversedCost,
        );
        await db
            .into(db.inventoryMovements)
            .insert(
              InventoryMovementsCompanion.insert(
                documentId: documentId,
                saleReturnLineId: Value(id),
                sourceLineId: Value('sale-return:${line.returnLineId}'),
                productId: line.productId,
                locationId: prepared.locationId,
                quantityDeltaMilli: line.baseMilli,
                carryingValueDeltaMinor: line.reversedCost,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
      }
      await _writeStock(stock, prepared.locationId, sequence);
      for (final sourceId
          in prepared.lines.map((e) => e.sourceDocumentId).toSet()) {
        await db
            .into(db.documentLinks)
            .insert(
              DocumentLinksCompanion.insert(
                sourceDocumentId: sourceId,
                relatedDocumentId: documentId,
                linkKind: 'sale_return',
              ),
            );
      }
      final customer = prepared.customerId == null
          ? null
          : await _partyBalance(prepared.customerId!);
      final receivableReduction = _min(
        prepared.total,
        customer?.receivableMinor ?? 0,
      );
      final customerCredit = prepared.total - receivableReduction;
      final lines = <_JournalLine>[
        _JournalLine(
          'sales_returns',
          prepared.total,
          0,
          partyId: prepared.customerId,
        ),
        _JournalLine('inventory', prepared.reversedCost, 0),
        if (command.settlement == CustomerReturnSettlement.cashRefund)
          _JournalLine('cash', 0, prepared.total)
        else ...[
          if (receivableReduction > 0)
            _JournalLine(
              'customer_receivable',
              0,
              receivableReduction,
              partyId: prepared.customerId,
            ),
          if (customerCredit > 0)
            _JournalLine(
              'customer_advance',
              0,
              customerCredit,
              partyId: prepared.customerId,
            ),
        ],
        _JournalLine('cogs', 0, prepared.reversedCost),
      ];
      if (prepared.customerId != null &&
          command.settlement == CustomerReturnSettlement.accountCredit) {
        await db
            .into(db.customerEntries)
            .insert(
              CustomerEntriesCompanion.insert(
                documentId: documentId,
                partyId: prepared.customerId!,
                receivableDeltaMinor: -receivableReduction,
                creditDeltaMinor: customerCredit,
                entryKind: 'sale_return',
                effectiveAtEpoch: command.effectiveAtEpoch,
                postingSequence: sequence,
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateCustomerBalance(
          prepared.customerId!,
          -receivableReduction,
          customerCredit,
          sequence,
        );
      }
      if (command.settlement == CustomerReturnSettlement.cashRefund) {
        await db
            .into(db.cashEntries)
            .insert(
              CashEntriesCompanion.insert(
                documentId: documentId,
                cashboxCode: command.cashboxCode.trim(),
                deltaMinor: -prepared.total,
                entryKind: 'customer_return_cash_refund',
                createdAtEpoch: command.postedAtEpoch,
              ),
            );
        await _updateCash(
          command.cashboxCode.trim(),
          -prepared.total,
          sequence,
        );
      }
      await _insertJournal(documentId, lines, command.postedAtEpoch);
      await _insertSummary(
        documentId,
        'sale_return',
        prepared.customerId,
        prepared.total,
        command.businessDate,
        sequence,
      );
      await _commitReceipt(
        command.operationId,
        command.postedAtEpoch,
        documentId,
      );
      return ReturnPostingResult(
        operationId: command.operationId.trim(),
        documentId: documentId,
        total: Money(prepared.total),
        carryingValue: Money(prepared.reversedCost),
        wasExisting: false,
      );
    });
  }

  Future<void> postCorrection() async {
    throw const CorrectionBlockedFailure(
      'backdated_or_dependent_correction_requires_approved_workflow',
    );
  }

  Future<ReturnPostingResult> _existingResult(
    String operationId,
    int id,
  ) async {
    final document = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (document == null) {
      throw const DatabaseFailure('operation_result_missing');
    }
    final value = await db
        .customSelect(
          'SELECT COALESCE(SUM(carrying_value_minor), 0) AS value '
          'FROM purchase_return_lines WHERE document_id = ?',
          variables: [Variable.withInt(id)],
          readsFrom: {db.purchaseReturnLines},
        )
        .getSingleOrNull();
    final saleValue = await db
        .customSelect(
          'SELECT COALESCE(SUM(reversed_cost_minor), 0) AS value '
          'FROM sale_return_lines WHERE document_id = ?',
          variables: [Variable.withInt(id)],
          readsFrom: {db.saleReturnLines},
        )
        .getSingleOrNull();
    return ReturnPostingResult(
      operationId: operationId.trim(),
      documentId: id,
      total: Money(document.netTotalMinor),
      carryingValue: Money(
        (value?.data['value'] as int? ?? 0) +
            (saleValue?.data['value'] as int? ?? 0),
      ),
      wasExisting: true,
    );
  }

  Future<_PurchasePreparedBundle> _preparePurchase(
    PurchaseReturnCommand command,
  ) async {
    final ids = command.lines.map((e) => e.sourcePurchaseLineId.trim()).toSet();
    if (ids.length != command.lines.length) {
      throw const ValidationFailure('return_source_line_duplicate');
    }
    final sourceRows = await (db.select(
      db.purchaseLines,
    )..where((t) => t.sourceLineId.isIn(ids))).get();
    if (sourceRows.length != ids.length) {
      throw const ValidationFailure('return_source_line_missing');
    }
    final documents =
        await (db.select(db.financialDocuments)..where(
              (t) => t.id.isIn(sourceRows.map((e) => e.documentId).toSet()),
            ))
            .get();
    final docs = {for (final row in documents) row.id: row};
    final party = await (db.select(
      db.catalogParties,
    )..where((t) => t.id.equals(command.supplierId))).getSingleOrNull();
    if (party == null ||
        !party.active ||
        (party.kind != 'supplier' && party.kind != 'both')) {
      throw const ValidationFailure('supplier_unavailable');
    }
    final location = await _resolveLocation(command.locationId);
    final units = await _units(sourceRows.map((e) => e.productId));
    final prior = await _purchasePrior(ids);
    final lines = <_PurchasePrepared>[];
    var allSourcesPaid = true;
    for (final input in command.lines) {
      final source = sourceRows.singleWhere(
        (row) => row.sourceLineId == input.sourcePurchaseLineId.trim(),
      );
      final doc = docs[source.documentId];
      if (doc == null ||
          doc.documentType != 'purchase' ||
          doc.supplierId != command.supplierId) {
        throw const ValidationFailure('return_source_party_mismatch');
      }
      if (source.currencyCode != command.currencyCode.trim().toUpperCase()) {
        throw const ReturnPolicyFailure('return_currency_mismatch');
      }
      if (doc.paidTotalMinor < doc.netTotalMinor) allSourcesPaid = false;
      final unitCode = (input.unitCode?.trim().isNotEmpty ?? false)
          ? input.unitCode!.trim()
          : source.unitCode;
      final unit = unitCode == source.unitCode
          ? null
          : units['${source.productId}:$unitCode'];
      if (unitCode != source.unitCode && unit == null) {
        throw const ValidationFailure('unit_unavailable');
      }
      final numerator = unit?.conversionNumerator ?? source.conversionNumerator;
      final denominator =
          unit?.conversionDenominator ?? source.conversionDenominator;
      final base = _toBase(
        input.quantity + input.bonusQuantity,
        numerator,
        denominator,
      );
      final paidBase = _toBase(input.quantity, numerator, denominator);
      final bonusBase = base - paidBase;
      if (base <= 0) throw const ValidationFailure('return_quantity_invalid');
      final old =
          prior[source.sourceLineId] ??
          (base: 0, paid: 0, bonus: 0, settlement: 0);
      final nextBase = old.base + base;
      final sourceBase = source.baseQuantityMilli;
      if (nextBase > sourceBase) {
        throw const ValidationFailure('return_over_quantity');
      }
      final nextPaid = old.paid + paidBase;
      final nextBonus = old.bonus + bonusBase;
      if (nextPaid > source.quantityMilli ||
          nextBonus > source.bonusQuantityMilli) {
        throw const ValidationFailure('return_over_quantity');
      }
      final target = _allocated(
        source.netAmountMinor,
        nextPaid,
        source.quantityMilli,
      );
      final settlement = target - old.settlement;
      lines.add(
        _PurchasePrepared(
          returnLineId: _required(input.returnLineId, 'return_line_id'),
          sourceLineId: source.sourceLineId,
          sourceDocumentId: source.documentId,
          productId: source.productId,
          unitCode: unitCode,
          numerator: numerator,
          denominator: denominator,
          quantityMilli: input.quantity.milliUnits,
          bonusMilli: input.bonusQuantity.milliUnits,
          baseMilli: base,
          originalUnitPrice: source.unitPriceMinor,
          originalDiscount: source.discountMinor,
          originalNet: source.netAmountMinor,
          settlement: settlement,
          carrying: 0,
          currency: source.currencyCode,
        ),
      );
    }
    final stock = await _stockMap(lines.map((e) => e.productId), location.id);
    var carrying = 0;
    final withCost = <_PurchasePrepared>[];
    for (final line in lines) {
      final current =
          stock[line.productId] ?? (quantityMilli: 0, carryingValueMinor: 0);
      try {
        final issue = MwaCostPool(
          quantity: Quantity(current.quantityMilli),
          carryingValue: Money(current.carryingValueMinor),
        ).issue(Quantity(line.baseMilli));
        stock[line.productId] = (
          quantityMilli: issue.remaining.quantity.milliUnits,
          carryingValueMinor: issue.remaining.carryingValue.minorUnits,
        );
        carrying += issue.releasedCost.minorUnits;
        withCost.add(line.copyWith(carrying: issue.releasedCost.minorUnits));
      } on StateError {
        throw const InsufficientStockFailure();
      }
    }
    final total = lines.fold(0, (sum, line) => sum + line.settlement);
    if (total != carrying) {
      throw const ReturnPolicyFailure('supplier_return_value_difference');
    }
    final token = _purchasePayload(command, prepared: withCost);
    return _PurchasePreparedBundle(
      lines: withCost,
      total: total,
      carrying: carrying,
      allSourcesPaid: allSourcesPaid,
      locationId: location.id,
      token: token,
    );
  }

  Future<_CustomerPreparedBundle> _prepareCustomer(
    CustomerReturnCommand command,
  ) async {
    final ids = command.lines.map((e) => e.sourceSaleLineId.trim()).toSet();
    if (ids.length != command.lines.length) {
      throw const ValidationFailure('return_source_line_duplicate');
    }
    final sourceRows = await (db.select(
      db.saleLines,
    )..where((t) => t.sourceLineId.isIn(ids))).get();
    if (sourceRows.length != ids.length) {
      throw const ValidationFailure('return_source_line_missing');
    }
    final documents =
        await (db.select(db.financialDocuments)..where(
              (t) => t.id.isIn(sourceRows.map((e) => e.documentId).toSet()),
            ))
            .get();
    final docs = {for (final row in documents) row.id: row};
    final expectedCustomer = command.customerId;
    int? resolvedCustomer;
    var allSourcesPaid = true;
    final units = await _units(sourceRows.map((e) => e.productId));
    final prior = await _salePrior(ids);
    final location = await _resolveLocation(command.locationId);
    final lines = <_CustomerPrepared>[];
    for (final input in command.lines) {
      final source = sourceRows.singleWhere(
        (row) => row.sourceLineId == input.sourceSaleLineId.trim(),
      );
      final doc = docs[source.documentId];
      if (doc == null || doc.documentType != 'sale') {
        throw const ValidationFailure('return_source_document_invalid');
      }
      if (source.currencyCode != command.currencyCode.trim().toUpperCase()) {
        throw const ReturnPolicyFailure('return_currency_mismatch');
      }
      if (expectedCustomer != null && doc.customerId != expectedCustomer) {
        throw const ValidationFailure('return_source_party_mismatch');
      }
      if (expectedCustomer == null && doc.customerId != null) {
        throw const ValidationFailure('return_customer_required');
      }
      if (resolvedCustomer != null && resolvedCustomer != doc.customerId) {
        throw const ValidationFailure('return_source_party_mismatch');
      }
      resolvedCustomer ??= doc.customerId;
      if (doc.paidTotalMinor < doc.netTotalMinor) allSourcesPaid = false;
      final unitCode = (input.unitCode?.trim().isNotEmpty ?? false)
          ? input.unitCode!.trim()
          : source.unitCode;
      final unit = unitCode == source.unitCode
          ? null
          : units['${source.productId}:$unitCode'];
      if (unitCode != source.unitCode && unit == null) {
        throw const ValidationFailure('unit_unavailable');
      }
      final numerator = unit?.conversionNumerator ?? source.conversionNumerator;
      final denominator =
          unit?.conversionDenominator ?? source.conversionDenominator;
      final base = _toBase(input.quantity, numerator, denominator);
      final old =
          prior[source.sourceLineId] ?? (base: 0, settlement: 0, cost: 0);
      final next = old.base + base;
      if (next > source.baseQuantityMilli) {
        throw const ValidationFailure('return_over_quantity');
      }
      final settlement =
          _allocated(source.netAmountMinor, next, source.baseQuantityMilli) -
          old.settlement;
      final reversedCost =
          _allocated(
            source.costOfGoodsSoldMinor,
            next,
            source.baseQuantityMilli,
          ) -
          old.cost;
      lines.add(
        _CustomerPrepared(
          returnLineId: _required(input.returnLineId, 'return_line_id'),
          sourceLineId: source.sourceLineId,
          sourceDocumentId: source.documentId,
          productId: source.productId,
          unitCode: unitCode,
          numerator: numerator,
          denominator: denominator,
          quantityMilli: input.quantity.milliUnits,
          baseMilli: base,
          originalUnitPrice: source.unitPriceMinor,
          originalDiscount: source.discountMinor,
          originalNet: source.netAmountMinor,
          settlement: settlement,
          reversedCost: reversedCost,
          currency: source.currencyCode,
        ),
      );
    }
    final total = lines.fold(0, (sum, line) => sum + line.settlement);
    final cost = lines.fold(0, (sum, line) => sum + line.reversedCost);
    return _CustomerPreparedBundle(
      lines: lines,
      total: total,
      reversedCost: cost,
      customerId: resolvedCustomer,
      allSourcesPaid: allSourcesPaid,
      locationId: location.id,
      token: _customerPayload(command, prepared: lines),
    );
  }

  Future<Map<String, ProductUnit>> _units(Iterable<int> productIds) async {
    final rows =
        await (db.select(db.productUnits)..where(
              (t) => t.productId.isIn(productIds) & t.active.equals(true),
            ))
            .get();
    return {for (final row in rows) '${row.productId}:${row.unitCode}': row};
  }

  Future<Map<String, ({int base, int paid, int bonus, int settlement})>>
  _purchasePrior(Set<String> ids) async {
    if (ids.isEmpty) return {};
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db
        .customSelect(
          '''SELECT source_purchase_line_id AS source_id,
          COALESCE(SUM(base_quantity_milli),0) AS base,
          COALESCE(SUM(quantity_milli),0) AS paid,
          COALESCE(SUM(bonus_quantity_milli),0) AS bonus,
          COALESCE(SUM(settlement_minor),0) AS settlement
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
          settlement: row.read<int>('settlement'),
        ),
    };
  }

  Future<Map<String, ({int base, int settlement, int cost})>> _salePrior(
    Set<String> ids,
  ) async {
    if (ids.isEmpty) return {};
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db
        .customSelect(
          '''SELECT source_sale_line_id AS source_id,
          COALESCE(SUM(base_quantity_milli),0) AS base,
          COALESCE(SUM(settlement_minor),0) AS settlement,
          COALESCE(SUM(reversed_cost_minor),0) AS cost
       FROM sale_return_lines WHERE source_sale_line_id IN ($placeholders)
       GROUP BY source_sale_line_id''',
          variables: [for (final id in ids) Variable.withString(id)],
          readsFrom: {db.saleReturnLines},
        )
        .get();
    return {
      for (final row in rows)
        row.read<String>('source_id'): (
          base: row.read<int>('base'),
          settlement: row.read<int>('settlement'),
          cost: row.read<int>('cost'),
        ),
    };
  }

  Future<CatalogStockLocation> _resolveLocation(int? id) async {
    final row = id == null
        ? await (db.select(db.catalogStockLocations)
                ..where((t) => t.isDefault.equals(true) & t.active.equals(true))
                ..limit(1))
              .getSingleOrNull()
        : await (db.select(db.catalogStockLocations)
                ..where((t) => t.id.equals(id) & t.active.equals(true)))
              .getSingleOrNull();
    if (row == null) throw const ValidationFailure('location_unavailable');
    return row;
  }

  Future<Map<int, ({int quantityMilli, int carryingValueMinor})>> _stockMap(
    Iterable<int> ids,
    int locationId,
  ) async {
    final rows =
        await (db.select(db.stockBalances)..where(
              (t) => t.productId.isIn(ids) & t.locationId.equals(locationId),
            ))
            .get();
    return {
      for (final row in rows)
        row.productId: (
          quantityMilli: row.quantityMilli,
          carryingValueMinor: row.carryingCostMinor,
        ),
    };
  }

  Future<void> _writeStock(
    Map<int, ({int quantityMilli, int carryingValueMinor})> stock,
    int locationId,
    int sequence,
  ) async {
    for (final entry in stock.entries) {
      if (entry.value.quantityMilli < 0 || entry.value.carryingValueMinor < 0) {
        throw const DatabaseFailure('stock_projection_invalid');
      }
      await db
          .into(db.stockBalances)
          .insertOnConflictUpdate(
            StockBalancesCompanion.insert(
              productId: entry.key,
              locationId: locationId,
              quantityMilli: entry.value.quantityMilli,
              carryingCostMinor: entry.value.carryingValueMinor,
              sourceSequence: sequence,
            ),
          );
    }
  }

  Future<
    ({
      int payableMinor,
      int supplierAdvanceMinor,
      int receivableMinor,
      int creditMinor,
    })?
  >
  _partyBalance(int id) async {
    final row = await (db.select(
      db.partyBalances,
    )..where((t) => t.partyId.equals(id))).getSingleOrNull();
    if (row == null) return null;
    return (
      payableMinor: row.payableMinor,
      supplierAdvanceMinor: row.supplierAdvanceMinor,
      receivableMinor: row.receivableMinor,
      creditMinor: row.creditMinor,
    );
  }

  Future<void> _updateSupplierBalance(
    int party,
    int payable,
    int advance,
    int sequence,
  ) async {
    final current = await _partyBalance(party);
    final nextPayable = (current?.payableMinor ?? 0) + payable;
    final nextAdvance = (current?.supplierAdvanceMinor ?? 0) + advance;
    if (nextPayable < 0 || nextAdvance < 0) {
      throw const DatabaseFailure('supplier_balance_invalid');
    }
    await db
        .into(db.partyBalances)
        .insertOnConflictUpdate(
          PartyBalancesCompanion.insert(
            partyId: Value(party),
            receivableMinor: Value(current?.receivableMinor ?? 0),
            payableMinor: Value(nextPayable),
            creditMinor: Value(current?.creditMinor ?? 0),
            supplierAdvanceMinor: Value(nextAdvance),
            sourceSequence: sequence,
          ),
        );
  }

  Future<void> _updateCustomerBalance(
    int party,
    int receivable,
    int credit,
    int sequence,
  ) async {
    final current = await _partyBalance(party);
    final nextReceivable = (current?.receivableMinor ?? 0) + receivable;
    final nextCredit = (current?.creditMinor ?? 0) + credit;
    if (nextReceivable < 0 || nextCredit < 0) {
      throw const DatabaseFailure('customer_balance_invalid');
    }
    await db
        .into(db.partyBalances)
        .insertOnConflictUpdate(
          PartyBalancesCompanion.insert(
            partyId: Value(party),
            receivableMinor: Value(nextReceivable),
            payableMinor: Value(current?.payableMinor ?? 0),
            creditMinor: Value(nextCredit),
            supplierAdvanceMinor: Value(current?.supplierAdvanceMinor ?? 0),
            sourceSequence: sequence,
          ),
        );
  }

  Future<int> _cash(String code) async {
    final row = await (db.select(
      db.cashBalances,
    )..where((t) => t.cashboxCode.equals(code))).getSingleOrNull();
    return row?.balanceMinor ?? 0;
  }

  Future<void> _updateCash(String code, int delta, int sequence) async {
    final next = await _cash(code) + delta;
    if (next < 0) throw const InsufficientCashFailure();
    await db
        .into(db.cashBalances)
        .insertOnConflictUpdate(
          CashBalancesCompanion.insert(
            cashboxCode: code,
            balanceMinor: next,
            sourceSequence: sequence,
          ),
        );
  }

  Future<void> _insertJournal(
    int documentId,
    List<_JournalLine> lines,
    int epoch,
  ) async {
    final debit = lines.fold(0, (sum, line) => sum + line.debit);
    final credit = lines.fold(0, (sum, line) => sum + line.credit);
    if (debit <= 0 || debit != credit) {
      throw const DatabaseFailure('unbalanced_journal');
    }
    final entry = await db
        .into(db.journalEntries)
        .insert(
          JournalEntriesCompanion.insert(
            documentId: documentId,
            totalDebitMinor: debit,
            totalCreditMinor: credit,
            createdAtEpoch: epoch,
          ),
        );
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      await db
          .into(db.journalLines)
          .insert(
            JournalLinesCompanion.insert(
              journalEntryId: entry,
              lineNumber: i + 1,
              accountRole: line.role,
              partyId: Value(line.partyId),
              debitMinor: line.debit,
              creditMinor: line.credit,
            ),
          );
    }
  }

  Future<void> _insertSummary(
    int documentId,
    String type,
    int? party,
    int total,
    int date,
    int sequence,
  ) async {
    final doc = await (db.select(
      db.financialDocuments,
    )..where((t) => t.id.equals(documentId))).getSingle();
    await db
        .into(db.documentSummaries)
        .insert(
          DocumentSummariesCompanion.insert(
            externalId: doc.externalId,
            documentType: type,
            businessDate: date,
            effectiveAtEpoch: doc.effectiveAtEpoch,
            postingSequence: sequence,
            partyId: Value(party),
            totalMinor: total,
            status: 'posted',
          ),
        );
  }

  Future<int?> _findExisting(String operation, String payload) async {
    final row = await (db.select(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operation.trim()))).getSingleOrNull();
    if (row == null) return null;
    if (row.payloadHash != payload ||
        row.status != 'committed' ||
        row.resultDocumentId == null) {
      throw IdempotencyConflictFailure(operation.trim());
    }
    return row.resultDocumentId;
  }

  Future<void> _insertReceipt(
    String operation,
    String payload,
    int count,
    int epoch,
  ) async {
    await db
        .into(db.operationReceipts)
        .insert(
          OperationReceiptsCompanion.insert(
            operationId: operation.trim(),
            payloadHash: payload,
            resultCode: 'posted_return',
            resultCount: count,
            status: 'pending',
            createdAtEpoch: epoch,
          ),
        );
  }

  Future<void> _commitReceipt(
    String operation,
    int epoch,
    int documentId,
  ) async {
    await ReportProjectionRepository.applyDocument(db, documentId);
    await (db.update(
      db.operationReceipts,
    )..where((t) => t.operationId.equals(operation.trim()))).write(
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
          'SELECT COALESCE(MAX(posting_sequence),0)+1 AS next_sequence FROM financial_documents',
          readsFrom: {db.financialDocuments},
        )
        .getSingle();
    return row.read<int>('next_sequence');
  }

  static int _allocated(int total, int returned, int source) {
    if (returned == 0) return 0;
    if (returned == source) return total;
    return (BigInt.from(total) * BigInt.from(returned) ~/ BigInt.from(source))
        .toInt();
  }

  static int _toBase(Quantity quantity, int numerator, int denominator) {
    final value = BigInt.from(quantity.milliUnits) * BigInt.from(numerator);
    final divisor = BigInt.from(denominator);
    if (value % divisor != BigInt.zero) {
      throw const ValidationFailure('quantity_conversion_unrepresentable');
    }
    final result = value ~/ divisor;
    if (result < BigInt.zero || result > BigInt.from(Quantity.maxMilliUnits)) {
      throw const ValidationFailure('quantity_conversion_overflow');
    }
    return result.toInt();
  }

  static int _min(int left, int right) => left < right ? left : right;

  static String _required(String value, String field) {
    if (value.trim().isEmpty) throw ValidationFailure('${field}_required');
    return value.trim();
  }

  static void _checkPreview(String? expected, String actual) {
    if (expected != null && expected != actual) {
      throw const ReturnPolicyFailure('return_preview_stale');
    }
  }

  static void _validatePurchaseCommand(PurchaseReturnCommand command) {
    if (command.operationId.trim().isEmpty ||
        command.lines.isEmpty ||
        command.currencyCode.trim().isEmpty ||
        command.cashboxCode.trim().isEmpty) {
      throw const ValidationFailure('return_identity_required');
    }
    if (command.businessDate < 0 ||
        command.effectiveAtEpoch < 0 ||
        command.postedAtEpoch < 0) {
      throw const ValidationFailure('return_date_invalid');
    }
    for (final line in command.lines) {
      if (line.quantity.isNegative || line.bonusQuantity.isNegative) {
        throw const ValidationFailure('return_quantity_invalid');
      }
    }
  }

  static void _validateCustomerCommand(CustomerReturnCommand command) {
    if (command.operationId.trim().isEmpty ||
        command.lines.isEmpty ||
        command.currencyCode.trim().isEmpty ||
        command.cashboxCode.trim().isEmpty) {
      throw const ValidationFailure('return_identity_required');
    }
    if (command.businessDate < 0 ||
        command.effectiveAtEpoch < 0 ||
        command.postedAtEpoch < 0) {
      throw const ValidationFailure('return_date_invalid');
    }
    for (final line in command.lines) {
      if (line.quantity.isZero || line.quantity.isNegative) {
        throw const ValidationFailure('return_quantity_invalid');
      }
    }
  }

  static String _purchasePayload(
    PurchaseReturnCommand command, {
    List<_PurchasePrepared>? prepared,
  }) {
    final lines = prepared == null
        ? [
            for (final line in command.lines)
              '${line.returnLineId}:${line.sourcePurchaseLineId}:${line.quantity.milliUnits}:${line.bonusQuantity.milliUnits}:${line.unitCode ?? ''}',
          ]
        : [
            for (final line in prepared)
              '${line.returnLineId}:${line.sourceLineId}:${line.quantityMilli}:${line.bonusMilli}:${line.unitCode}:${line.settlement}:${line.carrying}',
          ];
    return [
      'purchase_return',
      command.supplierId,
      command.locationId ?? 'default',
      command.currencyCode.trim().toUpperCase(),
      command.cashboxCode.trim(),
      command.settlement.name,
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
      ...lines,
    ].join('|');
  }

  static String _customerPayload(
    CustomerReturnCommand command, {
    List<_CustomerPrepared>? prepared,
  }) {
    final lines = prepared == null
        ? [
            for (final line in command.lines)
              '${line.returnLineId}:${line.sourceSaleLineId}:${line.quantity.milliUnits}:${line.unitCode ?? ''}',
          ]
        : [
            for (final line in prepared)
              '${line.returnLineId}:${line.sourceLineId}:${line.quantityMilli}:${line.unitCode}:${line.settlement}:${line.reversedCost}',
          ];
    return [
      'sale_return',
      command.customerId ?? 'anonymous',
      command.locationId ?? 'default',
      command.currencyCode.trim().toUpperCase(),
      command.cashboxCode.trim(),
      command.settlement.name,
      command.businessDate,
      command.effectiveAtEpoch,
      command.postedAtEpoch,
      ...lines,
    ].join('|');
  }
}

final class _JournalLine {
  const _JournalLine(this.role, this.debit, this.credit, {this.partyId});
  final String role;
  final int debit;
  final int credit;
  final int? partyId;
}

final class _PurchasePrepared {
  const _PurchasePrepared({
    required this.returnLineId,
    required this.sourceLineId,
    required this.sourceDocumentId,
    required this.productId,
    required this.unitCode,
    required this.numerator,
    required this.denominator,
    required this.quantityMilli,
    required this.bonusMilli,
    required this.baseMilli,
    required this.originalUnitPrice,
    required this.originalDiscount,
    required this.originalNet,
    required this.settlement,
    required this.carrying,
    required this.currency,
  });
  final String returnLineId;
  final String sourceLineId;
  final int sourceDocumentId;
  final int productId;
  final String unitCode;
  final int numerator;
  final int denominator;
  final int quantityMilli;
  final int bonusMilli;
  final int baseMilli;
  final int originalUnitPrice;
  final int originalDiscount;
  final int originalNet;
  final int settlement;
  final int carrying;
  final String currency;

  _PurchasePrepared copyWith({int? carrying}) => _PurchasePrepared(
    returnLineId: returnLineId,
    sourceLineId: sourceLineId,
    sourceDocumentId: sourceDocumentId,
    productId: productId,
    unitCode: unitCode,
    numerator: numerator,
    denominator: denominator,
    quantityMilli: quantityMilli,
    bonusMilli: bonusMilli,
    baseMilli: baseMilli,
    originalUnitPrice: originalUnitPrice,
    originalDiscount: originalDiscount,
    originalNet: originalNet,
    settlement: settlement,
    carrying: carrying ?? this.carrying,
    currency: currency,
  );
}

final class _PurchasePreparedBundle {
  const _PurchasePreparedBundle({
    required this.lines,
    required this.total,
    required this.carrying,
    required this.allSourcesPaid,
    required this.locationId,
    required this.token,
  });
  final List<_PurchasePrepared> lines;
  final int total;
  final int carrying;
  final bool allSourcesPaid;
  final int locationId;
  final String token;
}

final class _CustomerPrepared {
  const _CustomerPrepared({
    required this.returnLineId,
    required this.sourceLineId,
    required this.sourceDocumentId,
    required this.productId,
    required this.unitCode,
    required this.numerator,
    required this.denominator,
    required this.quantityMilli,
    required this.baseMilli,
    required this.originalUnitPrice,
    required this.originalDiscount,
    required this.originalNet,
    required this.settlement,
    required this.reversedCost,
    required this.currency,
  });
  final String returnLineId;
  final String sourceLineId;
  final int sourceDocumentId;
  final int productId;
  final String unitCode;
  final int numerator;
  final int denominator;
  final int quantityMilli;
  final int baseMilli;
  final int originalUnitPrice;
  final int originalDiscount;
  final int originalNet;
  final int settlement;
  final int reversedCost;
  final String currency;
}

final class _CustomerPreparedBundle {
  const _CustomerPreparedBundle({
    required this.lines,
    required this.total,
    required this.reversedCost,
    required this.customerId,
    required this.allSourcesPaid,
    required this.locationId,
    required this.token,
  });
  final List<_CustomerPrepared> lines;
  final int total;
  final int reversedCost;
  final int? customerId;
  final bool allSourcesPaid;
  final int locationId;
  final String token;
}
