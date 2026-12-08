import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/app/router/app_router.dart';
import 'package:tagerly/app/tagerly_app.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_contracts.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/reconciliation_contracts.dart';
import 'package:tagerly/data/repositories/reconciliation_posting_repository.dart';
import 'package:tagerly/data/repositories/reconciliation_read_repository.dart';
import 'package:tagerly/data/repositories/returns_read_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';
import 'package:tagerly/data/repositories/sales_read_contracts.dart';
import 'package:tagerly/design_system/components/discount_editor.dart';
import 'package:tagerly/design_system/components/payment_mode_control.dart';
import 'package:tagerly/features/activation/activation_providers.dart';
import 'package:tagerly/features/purchases/purchase_editor_controller.dart';
import 'package:tagerly/features/returns/return_editor_controller.dart';
import 'package:tagerly/features/sales/sale_editor_controller.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

import 'visual_font_loader.dart';

Future<void> _wait(WidgetTester tester, [int count = 8]) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<PartySummary> _party(BackendReadRepository masters, String kind) async {
  final page = await masters.searchPartiesPage(limit: 20);
  return page.items.firstWhere((item) => item.kind == kind);
}

void main() {
  testWidgets(
    'Phase 2.1 core screens render populated Arabic visual fixtures',
    (tester) async {
      await loadVisualTestFonts();
      tester.view.physicalSize = const Size(390, 884);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final db = AppDatabase.inMemory();
      final masters = BackendReadRepository(db);
      final purchases = PurchasePostingRepository(db);
      final sales = SalePostingRepository(db);
      final reconciliations = ReconciliationPostingRepository(db);

      final productA = await masters.createProduct(
        code: 'OIL-001',
        name: 'زيت عباد الشمس',
        baseUnitCode: 'زجاجة',
        defaultPurchasePriceMinor: 18000,
      );
      final productB = await masters.createProduct(
        code: 'SUGAR-001',
        name: 'سكر أبيض',
        baseUnitCode: 'كيس',
        defaultPurchasePriceMinor: 24000,
      );
      final supplierId = await masters.createParty(
        code: 'SUP-001',
        name: 'مخازن البركة',
        kind: 'supplier',
      );
      final customerId = await masters.createParty(
        code: 'CUS-001',
        name: 'محل النور',
        kind: 'customer',
      );
      final locationId = await masters.createStockLocation(
        code: 'MAIN',
        name: 'المخزن الرئيسي',
        isDefault: true,
      );
      final retailId = await masters.createPriceList(
        code: 'retail',
        name: 'تجزئة',
        kind: 'retail',
        currencyCode: 'EGP',
      );
      final wholesaleId = await masters.createPriceList(
        code: 'wholesale',
        name: 'جملة',
        kind: 'wholesale',
        currencyCode: 'EGP',
      );
      final halfWholesaleId = await masters.createPriceList(
        code: 'half-wholesale',
        name: 'نص جملة',
        kind: 'half_wholesale',
        currencyCode: 'EGP',
      );
      for (final priceList in [retailId, wholesaleId, halfWholesaleId]) {
        await masters.setPriceListEntry(
          priceListId: priceList,
          productId: productA,
          unitCode: 'زجاجة',
          priceMinor: priceList == retailId ? 30000 : 26000,
        );
        await masters.setPriceListEntry(
          priceListId: priceList,
          productId: productB,
          unitCode: 'كيس',
          priceMinor: priceList == retailId ? 45000 : 39000,
        );
      }

      await purchases.postCashFunding(
        const CashFundingCommand(
          operationId: 'phase-2-ui-funding',
          amount: Money(1000000),
          source: CashFundingSource.ownerCapital,
          businessDate: 20261208,
          effectiveAtEpoch: 1,
          postedAtEpoch: 1,
        ),
      );
      await purchases.postPurchase(
        PurchasePostingCommand(
          operationId: 'phase-2-ui-purchase',
          supplierId: supplierId,
          locationId: locationId,
          lines: [
            PurchaseLineInput(
              sourceLineId: 'phase-2-ui-purchase-oil',
              productId: productA,
              unitCode: 'زجاجة',
              quantity: Quantity.fromWhole(24),
              bonusQuantity: Quantity.fromWhole(3),
              unitPrice: const Money(18000),
            ),
            PurchaseLineInput(
              sourceLineId: 'phase-2-ui-purchase-sugar',
              productId: productB,
              unitCode: 'كيس',
              quantity: Quantity.fromWhole(12),
              unitPrice: const Money(24000),
            ),
          ],
          discount: const PurchaseDiscount.fixed(Money(20000)),
          paidAmount: Money.zero,
          businessDate: 20261208,
          effectiveAtEpoch: 2,
          postedAtEpoch: 2,
        ),
      );
      await sales.postSale(
        SalePostingCommand(
          operationId: 'phase-2-ui-previous-sale',
          customerId: customerId,
          priceListId: retailId,
          locationId: locationId,
          lines: [
            SaleLineInput(
              sourceLineId: 'phase-2-ui-previous-sale-oil',
              productId: productA,
              unitCode: 'زجاجة',
              quantity: Quantity.fromWhole(2),
            ),
            SaleLineInput(
              sourceLineId: 'phase-2-ui-previous-sale-sugar',
              productId: productB,
              unitCode: 'كيس',
              quantity: Quantity.one,
            ),
          ],
          paidAmount: const Money(30000),
          businessDate: 20261208,
          effectiveAtEpoch: 3,
          postedAtEpoch: 3,
        ),
      );
      await sales.postCustomerCollection(
        CustomerCollectionCommand(
          operationId: 'phase-2-ui-collection',
          customerId: customerId,
          amount: Money(20000),
          businessDate: 20261208,
          effectiveAtEpoch: 4,
          postedAtEpoch: 4,
        ),
      );
      final expectedCash = await ReconciliationReadRepository(db)
          .fetchCashExpected();
      final cashReview = await reconciliations.saveCashReconciliation(
        CashReconciliationCommand(
          operationId: 'phase-2-ui-cash-count',
          cashboxCode: 'main',
          actualBalance: expectedCash.expectedBalance,
          businessDate: 20261208,
          effectiveAtEpoch: 5,
          postedAtEpoch: 5,
        ),
      );
      await reconciliations.confirmCashReconciliation(
        CashReconciliationConfirmation(
          operationId: 'phase-2-ui-cash-count-confirm',
          documentId: cashReview.documentId,
          postedAtEpoch: 6,
        ),
      );

      final supplier = await _party(masters, 'supplier');
      final customer = await _party(masters, 'customer');
      final productSnapshotA = (await masters.fetchProductPriceSnapshot(
        productA,
      ))!;
      final productSnapshotB = (await masters.fetchProductPriceSnapshot(
        productB,
      ))!;

      final container = ProviderContainer(
        overrides: [
          secureStorageProvider.overrideWithValue(
            MemorySecureStorage(installationId: 'phase-2-ui'),
          ),
          activationStatusProvider.overrideWith(
            (ref) async =>
                const ActivationStatus(state: ActivationState.active),
          ),
          productionDatabaseProvider.overrideWith((ref) async => db),
          licensedDatabaseSessionProvider.overrideWith(
            (ref) async => LicensedDatabaseSession(
              database: db,
              gate: const _AlwaysActiveGate(),
            ),
          ),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await db.close();
      });

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const TagerlyApp(),
        ),
      );
      await _wait(tester, 16);
      expect(find.text('بيع جديد'), findsWidgets);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile(
          '../../artifacts/visual_qa/corrected/home/flutter-actual.png',
        ),
      );

      container.read(appRouterProvider).go('/purchases/new');
      await _wait(tester, 14);
      final purchaseController = container.read(
        purchaseEditorProvider.notifier,
      );
      await purchaseController.selectSupplier(supplier);
      purchaseController.addProductLine(productSnapshotA);
      purchaseController.addProductLine(productSnapshotB);
      final purchaseLines = container.read(purchaseEditorProvider).lines;
      purchaseController.updateLine(
        purchaseLines[0].sourceLineId,
        quantity: Quantity.fromWhole(8),
        bonusQuantity: Quantity.fromWhole(1),
        unitPrice: const Money(18500),
      );
      purchaseController.updateLine(
        purchaseLines[1].sourceLineId,
        quantity: Quantity.fromWhole(4),
        unitPrice: const Money(24500),
      );
      purchaseController.setDiscountMode(DiscountMode.fixed);
      purchaseController.setFixedDiscount(const Money(5000));
      purchaseController.setPaymentMode(PaymentMode.partial);
      purchaseController.setPartialPaidAmount(const Money(80000));
      await _wait(tester, 6);
      expect(find.text('مخازن البركة'), findsOneWidget);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile(
          '../../artifacts/visual_qa/corrected/purchase/flutter-actual.png',
        ),
      );

      container.read(appRouterProvider).go('/sales/new');
      await _wait(tester, 14);
      final saleController = container.read(saleEditorProvider.notifier);
      await saleController.selectCustomer(customer);
      saleController.addProductLine(
        SaleProductPickerItem(
          productId: productA,
          code: productSnapshotA.code,
          name: productSnapshotA.name,
          unitCode: productSnapshotA.baseUnitCode,
          price: const Money(30000),
          availableQuantity: Quantity.fromWhole(25),
        ),
      );
      saleController.addProductLine(
        SaleProductPickerItem(
          productId: productB,
          code: productSnapshotB.code,
          name: productSnapshotB.name,
          unitCode: productSnapshotB.baseUnitCode,
          price: const Money(45000),
          availableQuantity: Quantity.fromWhole(11),
        ),
      );
      final saleLines = container.read(saleEditorProvider).lines;
      saleController.updateLine(
        saleLines[0].sourceLineId,
        quantity: Quantity.fromWhole(3),
      );
      saleController.updateLine(
        saleLines[1].sourceLineId,
        quantity: Quantity.one,
      );
      saleController.setDiscountMode(DiscountMode.fixed);
      saleController.setFixedDiscount(const Money(1000));
      saleController.setPaymentMode(PaymentMode.partial);
      saleController.setPartialPaidAmount(const Money(50000));
      await _wait(tester, 6);
      expect(find.text('محل النور'), findsOneWidget);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile(
          '../../artifacts/visual_qa/corrected/sales/flutter-actual.png',
        ),
      );

      container.read(appRouterProvider).go('/returns/new');
      await _wait(tester, 10);
      final sourcePage = await ReturnsReadRepository(db)
          .searchSourceDocuments(documentType: 'purchase');
      expect(sourcePage.items, isNotEmpty);
      await container
          .read(returnEditorProvider.notifier)
          .loadSource(sourcePage.items.first);
      await _wait(tester, 14);
      container.read(returnEditorProvider.notifier).selectAll();
      container.read(returnEditorProvider.notifier).setCashRefund(true);
      await _wait(tester, 6);
      expect(find.text('زيت عباد الشمس'), findsOneWidget);
      expect(find.text('سكر أبيض'), findsOneWidget);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile(
          '../../artifacts/visual_qa/corrected/returns/flutter-actual.png',
        ),
      );
    },
  );
}

final class _AlwaysActiveGate implements ProtectedOperationGate {
  const _AlwaysActiveGate();

  @override
  Future<void> requireActive() async {}
}
