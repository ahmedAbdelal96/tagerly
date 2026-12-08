import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/core/formatting/arabic_numbers.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_contracts.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/purchase_posting_contracts.dart';
import 'package:tagerly/data/repositories/purchase_posting_repository.dart';
import 'package:tagerly/data/repositories/returns_read_repository.dart';
import 'package:tagerly/data/repositories/sale_posting_contracts.dart';
import 'package:tagerly/data/repositories/sale_posting_repository.dart';
import 'package:tagerly/data/repositories/sales_read_contracts.dart';
import 'package:tagerly/design_system/components/payment_mode_control.dart';
import 'package:tagerly/design_system/theme/tagerly_theme.dart';
import 'package:tagerly/features/purchases/purchase_editor_controller.dart';
import 'package:tagerly/features/purchases/purchase_editor_screen.dart';
import 'package:tagerly/features/returns/return_editor_controller.dart';
import 'package:tagerly/features/returns/return_editor_screen.dart';
import 'package:tagerly/features/sales/sale_editor_controller.dart';
import 'package:tagerly/features/sales/sale_editor_screen.dart';
import 'package:tagerly/l10n/app_localizations.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

import 'visual_font_loader.dart';

void main() {
  testWidgets('captures financial values that are visibly painted', (
    tester,
  ) async {
    await loadVisualTestFonts();
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await _capturePurchase(tester);
    await _captureSale(tester);
    await _captureSupplierReturn(tester);
    await _captureCustomerReturn(tester);
  });
}

Future<void> _capturePurchase(WidgetTester tester) async {
  final db = AppDatabase.inMemory();
  addTearDown(db.close);
  final container = _container(db);
  addTearDown(container.dispose);
  await _pump(tester, container, const PurchaseEditorScreen());
  final controller = container.read(purchaseEditorProvider.notifier);
  controller.addProductLine(
    const ProductPriceSnapshot(
      productId: 1,
      code: 'OIL-FIN-001',
      name: 'زيت عباد الشمس',
      baseUnitCode: 'زجاجة',
      purchasePriceMinor: 120000,
      purchasePriceUnitCode: 'زجاجة',
    ),
  );
  controller.addProductLine(
    const ProductPriceSnapshot(
      productId: 2,
      code: 'SUG-FIN-001',
      name: 'سكر فاخر',
      baseUnitCode: 'كيس',
      purchasePriceMinor: 121000,
      purchasePriceUnitCode: 'كيس',
    ),
  );
  controller.setPaymentMode(PaymentMode.partial);
  controller.setPartialPaidAmount(const Money(80000));
  await _settle(tester);

  _expectPaintedMoney(tester, const Money(120000));
  _expectPaintedMoney(tester, const Money(121000));
  _expectFooter(
    tester,
    const Money(241000),
    const Money(80000),
    const Money(161000),
  );
  await expectLater(
    find.byKey(const ValueKey('financial-rendering-viewport')),
    matchesGoldenFile(
      '../../artifacts/visual_qa/financial-rendering-fix/purchase-390x884.png',
    ),
  );
}

Future<void> _captureSale(WidgetTester tester) async {
  final db = AppDatabase.inMemory();
  addTearDown(db.close);
  final masters = BackendReadRepository(db);
  final priceListId = await masters.createPriceList(
    code: 'RETAIL-FIN',
    name: 'بيع تجزئة',
    kind: 'retail',
    currencyCode: 'EGP',
  );
  final container = _container(db);
  addTearDown(container.dispose);
  await _pump(tester, container, const SaleEditorScreen());
  await _settle(tester);
  expect(container.read(saleEditorProvider).selectedPriceList?.id, priceListId);
  final controller = container.read(saleEditorProvider.notifier);
  controller.addProductLine(
    const SaleProductPickerItem(
      productId: 1,
      code: 'OIL-FIN-001',
      name: 'زيت عباد الشمس',
      unitCode: 'زجاجة',
      price: Money(67000),
      availableQuantity: Quantity(100000),
    ),
  );
  controller.addProductLine(
    const SaleProductPickerItem(
      productId: 2,
      code: 'SUG-FIN-001',
      name: 'سكر فاخر',
      unitCode: 'كيس',
      price: Money(67000),
      availableQuantity: Quantity(100000),
    ),
  );
  controller.setPaymentMode(PaymentMode.partial);
  controller.setPartialPaidAmount(const Money(50000));
  await _settle(tester);

  _expectPaintedMoney(tester, const Money(67000));
  _expectFooter(
    tester,
    const Money(134000),
    const Money(50000),
    const Money(84000),
  );
  await expectLater(
    find.byKey(const ValueKey('financial-rendering-viewport')),
    matchesGoldenFile(
      '../../artifacts/visual_qa/financial-rendering-fix/sale-390x884.png',
    ),
  );
}

Future<void> _captureSupplierReturn(WidgetTester tester) async {
  final db = AppDatabase.inMemory();
  addTearDown(db.close);
  final masters = BackendReadRepository(db);
  final productId = await masters.createProduct(
    code: 'OIL-RET-SUP',
    name: 'زيت عباد الشمس',
    baseUnitCode: 'زجاجة',
    defaultPurchasePriceMinor: 18000,
  );
  final supplierId = await masters.createParty(
    code: 'SUP-FIN',
    name: 'مخازن النيل',
    kind: 'supplier',
  );
  final locationId = await masters.createStockLocation(
    code: 'MAIN-FIN',
    name: 'المخزن الرئيسي',
    isDefault: true,
  );
  await PurchasePostingRepository(db).postPurchase(
    PurchasePostingCommand(
      operationId: 'financial-rendering-supplier-source',
      supplierId: supplierId,
      locationId: locationId,
      lines: [
        PurchaseLineInput(
          sourceLineId: 'financial-rendering-supplier-source-line',
          productId: productId,
          unitCode: 'زجاجة',
          quantity: Quantity.fromWhole(8),
          unitPrice: const Money(18000),
        ),
      ],
      paidAmount: Money.zero,
      businessDate: 20261208,
      effectiveAtEpoch: 1,
      postedAtEpoch: 1,
    ),
  );
  final container = _container(db);
  addTearDown(container.dispose);
  await _pump(tester, container, const ReturnEditorScreen());
  final source = (await ReturnsReadRepository(
    db,
  ).searchSourceDocuments(documentType: 'purchase')).items.single;
  final controller = container.read(returnEditorProvider.notifier);
  await controller.loadSource(source);
  controller.selectAll();
  controller.setCashRefund(true);
  await _settle(tester);

  _expectPaintedMoney(tester, const Money(144000));
  _expectFooter(tester, const Money(144000), const Money(144000), Money.zero);
  await expectLater(
    find.byKey(const ValueKey('financial-rendering-viewport')),
    matchesGoldenFile(
      '../../artifacts/visual_qa/financial-rendering-fix/supplier-return-390x884.png',
    ),
  );
}

Future<void> _captureCustomerReturn(WidgetTester tester) async {
  final db = AppDatabase.inMemory();
  addTearDown(db.close);
  final masters = BackendReadRepository(db);
  final productId = await masters.createProduct(
    code: 'OIL-RET-CUS',
    name: 'زيت عباد الشمس',
    baseUnitCode: 'زجاجة',
    defaultPurchasePriceMinor: 10000,
  );
  final supplierId = await masters.createParty(
    code: 'SUP-FIN-CUS',
    name: 'مخازن النيل',
    kind: 'supplier',
  );
  final customerId = await masters.createParty(
    code: 'CUS-FIN',
    name: 'محل الأمل',
    kind: 'customer',
  );
  final locationId = await masters.createStockLocation(
    code: 'MAIN-CUS',
    name: 'المخزن الرئيسي',
    isDefault: true,
  );
  await PurchasePostingRepository(db).postPurchase(
    PurchasePostingCommand(
      operationId: 'financial-rendering-customer-stock',
      supplierId: supplierId,
      locationId: locationId,
      lines: [
        PurchaseLineInput(
          sourceLineId: 'financial-rendering-customer-stock-line',
          productId: productId,
          unitCode: 'زجاجة',
          quantity: Quantity.fromWhole(10),
          unitPrice: const Money(10000),
        ),
      ],
      paidAmount: Money.zero,
      businessDate: 20261208,
      effectiveAtEpoch: 1,
      postedAtEpoch: 1,
    ),
  );
  final priceListId = await masters.createPriceList(
    code: 'RETAIL-RET-CUS',
    name: 'بيع تجزئة',
    kind: 'retail',
    currencyCode: 'EGP',
  );
  await masters.setPriceListEntry(
    priceListId: priceListId,
    productId: productId,
    unitCode: 'زجاجة',
    priceMinor: 15000,
  );
  final sale = await SalePostingRepository(db).postSale(
    SalePostingCommand(
      operationId: 'financial-rendering-customer-sale',
      customerId: customerId,
      priceListId: priceListId,
      locationId: locationId,
      lines: [
        SaleLineInput(
          sourceLineId: 'financial-rendering-customer-sale-line',
          productId: productId,
          unitCode: 'زجاجة',
          quantity: Quantity.fromWhole(6),
        ),
      ],
      paidAmount: Money.zero,
      businessDate: 20261208,
      effectiveAtEpoch: 2,
      postedAtEpoch: 2,
    ),
  );
  final container = _container(db);
  addTearDown(container.dispose);
  await _pump(tester, container, const ReturnEditorScreen());
  final controller = container.read(returnEditorProvider.notifier);
  controller.setKind(ReturnKind.customer);
  final source = (await ReturnsReadRepository(
    db,
  ).searchSourceDocuments(documentType: 'sale')).items.single;
  expect(source.id, sale.documentId);
  await controller.loadSource(source);
  controller.selectAll();
  await _settle(tester);

  _expectPaintedMoney(tester, const Money(90000));
  _expectFooter(tester, const Money(90000), Money.zero, const Money(90000));
  await expectLater(
    find.byKey(const ValueKey('financial-rendering-viewport')),
    matchesGoldenFile(
      '../../artifacts/visual_qa/financial-rendering-fix/customer-return-390x884.png',
    ),
  );
}

ProviderContainer _container(AppDatabase db) => ProviderContainer(
  overrides: [
    licensedDatabaseSessionProvider.overrideWith(
      (ref) async =>
          LicensedDatabaseSession(database: db, gate: const _ActiveGate()),
    ),
  ],
);

Future<void> _pump(
  WidgetTester tester,
  ProviderContainer container,
  Widget child,
) async {
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: const Locale('ar'),
        theme: TagerlyTheme.light(),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: RepaintBoundary(
          key: const ValueKey('financial-rendering-viewport'),
          child: child,
        ),
      ),
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var index = 0; index < 12; index++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void _expectPaintedMoney(WidgetTester tester, Money value) {
  final text = ArabicNumbers.formatMoney(value, currencyLabel: 'ج.م');
  final finder = find.text(text);
  expect(
    finder,
    findsWidgets,
    reason: 'Expected visible financial text: $text',
  );
  for (final widget in tester.widgetList<Text>(finder)) {
    expect(widget.style?.color, TagerlyTheme.light().colorScheme.onSurface);
  }
  final rect = tester.getRect(finder.first);
  expect(rect.top, greaterThanOrEqualTo(0));
  expect(rect.bottom, lessThanOrEqualTo(884));
}

void _expectFooter(
  WidgetTester tester,
  Money net,
  Money paid,
  Money remaining,
) {
  _expectPaintedMoney(tester, net);
  _expectPaintedMoney(tester, paid);
  _expectPaintedMoney(tester, remaining);
}

final class _ActiveGate implements ProtectedOperationGate {
  const _ActiveGate();

  @override
  Future<void> requireActive() async {}
}
