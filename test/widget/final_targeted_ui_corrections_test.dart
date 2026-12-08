import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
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
import 'package:tagerly/design_system/components/sticky_save_summary.dart';
import 'package:tagerly/design_system/layouts/app_shell_scaffold.dart';
import 'package:tagerly/design_system/theme/tagerly_theme.dart';
import 'package:tagerly/design_system/components/payment_mode_control.dart';
import 'package:tagerly/features/home/home_dashboard_screen.dart';
import 'package:tagerly/features/operations/operations_screen.dart';
import 'package:tagerly/features/purchases/purchase_editor_controller.dart';
import 'package:tagerly/features/purchases/purchase_editor_screen.dart';
import 'package:tagerly/features/returns/return_editor_controller.dart';
import 'package:tagerly/features/returns/return_editor_screen.dart';
import 'package:tagerly/features/sales/sale_editor_controller.dart';
import 'package:tagerly/features/sales/sale_editor_screen.dart';
import 'package:tagerly/data/repositories/sales_read_contracts.dart';
import 'package:tagerly/l10n/app_localizations.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

import 'visual_font_loader.dart';

void main() {
  testWidgets('captures full viewport UI at final target widths', (
    tester,
  ) async {
    await loadVisualTestFonts();
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    await _seedDashboard(db);
    final container = _container(db);
    addTearDown(container.dispose);

    for (final width in [320.0, 360.0, 390.0, 430.0]) {
      await _pump(
        tester,
        container,
        MainNavigationShell(
          currentIndex: 0,
          onSelectTab: (_) {},
          body: const HomeDashboardScreen(),
        ),
        Size(width, 884),
      );
      await _settle(tester);
      _expectNoLayoutException(tester);
      expect(find.byType(NavigationBar), findsOneWidget);
      await expectLater(
        find.byKey(const ValueKey('final-viewport')),
        matchesGoldenFile(
          '../../artifacts/visual_qa/final-corrections/home-${width.toInt()}x884.png',
        ),
      );
    }

    await _pump(
      tester,
      container,
      MainNavigationShell(
        currentIndex: 0,
        onSelectTab: (_) {},
        body: const HomeDashboardScreen(),
      ),
      const Size(320, 884),
      textScale: 2,
    );
    await _settle(tester);
    _expectNoLayoutException(tester);
    expect(find.byType(NavigationBar), findsOneWidget);

    await _pump(
      tester,
      container,
      MainNavigationShell(
        currentIndex: 1,
        onSelectTab: (_) {},
        body: const OperationsScreen(),
      ),
      const Size(390, 884),
    );
    await _settle(tester);
    _expectNoLayoutException(tester);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(container.read(operationsProvider).items, hasLength(20));
    expect(find.textContaining('فاتورة-'), findsWidgets);
    await expectLater(
      find.byKey(const ValueKey('final-viewport')),
      matchesGoldenFile(
        '../../artifacts/visual_qa/final-corrections/operations-390x884.png',
      ),
    );
  });

  testWidgets('renders ten-line editors and all financial footer values', (
    tester,
  ) async {
    await loadVisualTestFonts();
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final purchaseDb = AppDatabase.inMemory();
    addTearDown(purchaseDb.close);
    final purchaseContainer = _container(purchaseDb);
    addTearDown(purchaseContainer.dispose);
    await _pump(
      tester,
      purchaseContainer,
      const PurchaseEditorScreen(),
      const Size(390, 884),
    );
    final purchaseController = purchaseContainer.read(
      purchaseEditorProvider.notifier,
    );
    for (var index = 0; index < 10; index++) {
      purchaseController.addProductLine(
        ProductPriceSnapshot(
          productId: index + 1,
          code: 'OIL-${index + 1}',
          name: 'زيت اختبار ${index + 1}',
          baseUnitCode: 'زجاجة',
          purchasePriceMinor: 10000 + (index * 1000),
          purchasePriceUnitCode: 'زجاجة',
        ),
      );
    }
    purchaseController.setPaymentMode(PaymentMode.partial);
    purchaseController.setPartialPaidAmount(const Money(80000));
    await tester.pump();
    await _settle(tester);
    _expectNoLayoutException(tester);
    final purchaseState = purchaseContainer.read(purchaseEditorProvider);
    _expectFooterValues(
      tester,
      labels: ['صافي الفاتورة', 'المبلغ المدفوع للمورد', 'المتبقي للمورد'],
      values: [
        purchaseState.displayNet,
        purchaseState.effectivePaid,
        purchaseState.displayRemaining,
      ],
    );
    final purchaseHeight = tester
        .getSize(find.byKey(ValueKey(purchaseState.lines.first.sourceLineId)))
        .height;
    final purchaseVisible = _visibleKeys(
      tester,
      purchaseState.lines.map((line) => line.sourceLineId),
    );
    await expectLater(
      find.byKey(const ValueKey('final-viewport')),
      matchesGoldenFile(
        '../../artifacts/visual_qa/final-corrections/purchase-390x884.png',
      ),
    );

    final saleDb = AppDatabase.inMemory();
    addTearDown(saleDb.close);
    final saleRepo = BackendReadRepository(saleDb);
    await saleRepo.createPriceList(
      code: 'RETAIL-FINAL',
      name: 'بيع تجزئة',
      kind: 'retail',
      currencyCode: 'EGP',
    );
    final saleContainer = _container(saleDb);
    addTearDown(saleContainer.dispose);
    await _pump(
      tester,
      saleContainer,
      const SaleEditorScreen(),
      const Size(390, 884),
    );
    await _settle(tester);
    final saleController = saleContainer.read(saleEditorProvider.notifier);
    for (var index = 0; index < 10; index++) {
      saleController.addProductLine(
        SaleProductPickerItem(
          productId: index + 1,
          code: 'OIL-${index + 1}',
          name: 'زيت اختبار ${index + 1}',
          unitCode: 'زجاجة',
          price: Money(10000 + (index * 1000)),
          availableQuantity: Quantity(100000),
        ),
      );
    }
    saleController.setPaymentMode(PaymentMode.partial);
    saleController.setPartialPaidAmount(const Money(50000));
    await tester.pump();
    await _settle(tester);
    _expectNoLayoutException(tester);
    final saleState = saleContainer.read(saleEditorProvider);
    _expectFooterValues(
      tester,
      labels: ['صافي الفاتورة', 'المدفوع من العميل', 'المتبقي على العميل'],
      values: [
        saleState.displayNet,
        saleState.effectivePaid,
        saleState.displayRemaining,
      ],
    );
    final saleHeight = tester
        .getSize(find.byKey(ValueKey(saleState.lines.first.sourceLineId)))
        .height;
    final saleVisible = _visibleKeys(
      tester,
      saleState.lines.map((line) => line.sourceLineId),
    );
    await expectLater(
      find.byKey(const ValueKey('final-viewport')),
      matchesGoldenFile(
        '../../artifacts/visual_qa/final-corrections/sale-390x884.png',
      ),
    );

    stdout.writeln(
      'Final UI measurements: purchaseLine=${purchaseHeight.toStringAsFixed(1)}dp '
      'visible=$purchaseVisible/10, saleLine=${saleHeight.toStringAsFixed(1)}dp '
      'visible=$saleVisible/10',
    );
  });

  testWidgets('renders zero, partial and large footer amounts explicitly', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        theme: TagerlyTheme.light(),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const Scaffold(
          body: StickySaveSummary(
            netTotal: Money(241000),
            paidAmount: Money(80000),
            remainingAmount: Money(161000),
            saveLabel: 'حفظ الفاتورة',
            pendingLabel: 'جارٍ الحفظ',
            isPending: false,
            onSave: _noop,
            netLabel: 'صافي الفاتورة',
            paidLabel: 'المبلغ المدفوع للمورد',
            remainingLabel: 'المتبقي للمورد',
          ),
        ),
      ),
    );
    await tester.pump();
    _expectFooterText(tester, 'صافي الفاتورة', Money(241000));
    _expectFooterText(tester, 'المبلغ المدفوع للمورد', Money(80000));
    _expectFooterText(tester, 'المتبقي للمورد', Money(161000));

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        theme: TagerlyTheme.light(),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const Scaffold(
          body: StickySaveSummary(
            netTotal: Money.zero,
            paidAmount: Money.zero,
            remainingAmount: Money(999999999),
            saveLabel: 'حفظ الفاتورة',
            pendingLabel: 'جارٍ الحفظ',
            isPending: false,
            onSave: _noop,
            netLabel: 'صافي الفاتورة',
            paidLabel: 'المدفوع من العميل',
            remainingLabel: 'المتبقي على العميل',
          ),
        ),
      ),
    );
    await tester.pump();
    _expectFooterText(tester, 'صافي الفاتورة', Money.zero);
    _expectFooterText(tester, 'المدفوع من العميل', Money.zero);
    _expectFooterText(tester, 'المتبقي على العميل', Money(999999999));
    await _settle(tester);
  });

  testWidgets('captures a populated return with source quantities', (
    tester,
  ) async {
    await loadVisualTestFonts();
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final masters = BackendReadRepository(db);
    final productId = await masters.createProduct(
      code: 'OIL-RET-001',
      name: 'زيت عباد الشمس',
      baseUnitCode: 'زجاجة',
      defaultPurchasePriceMinor: 18000,
    );
    final supplierId = await masters.createParty(
      code: 'SUP-RET-001',
      name: 'مخازن النيل',
      kind: 'supplier',
    );
    final locationId = await masters.createStockLocation(
      code: 'MAIN-RET',
      name: 'المخزن الرئيسي',
      isDefault: true,
    );
    await PurchasePostingRepository(db).postPurchase(
      PurchasePostingCommand(
        operationId: 'final-ui-return-source',
        supplierId: supplierId,
        locationId: locationId,
        lines: [
          PurchaseLineInput(
            sourceLineId: 'final-ui-return-source-line',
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
    await _pump(
      tester,
      container,
      const ReturnEditorScreen(),
      const Size(390, 884),
    );
    final sources = await ReturnsReadRepository(db)
        .searchSourceDocuments(documentType: 'purchase');
    await container
        .read(returnEditorProvider.notifier)
        .loadSource(sources.items.single);
    await _settle(tester);
    container.read(returnEditorProvider.notifier).selectAll();
    await tester.pump();
    await _settle(tester);
    _expectNoLayoutException(tester);
    expect(find.text('زيت عباد الشمس'), findsOneWidget);
    expect(find.text('8'), findsWidgets);
    await expectLater(
      find.byKey(const ValueKey('final-viewport')),
      matchesGoldenFile(
        '../../artifacts/visual_qa/final-corrections/returns-390x884.png',
      ),
    );
  });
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
  Size size, {
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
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
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: RepaintBoundary(
          key: const ValueKey('final-viewport'),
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

void _expectNoLayoutException(WidgetTester tester) {
  expect(tester.takeException(), isNull);
}

void _expectFooterValues(
  WidgetTester tester, {
  required List<String> labels,
  required List<Money> values,
}) {
  expect(labels, hasLength(3));
  expect(values, hasLength(3));
  for (var index = 0; index < labels.length; index++) {
    expect(find.text(labels[index]), findsOneWidget);
    expect(
      find.text(ArabicNumbers.formatMoney(values[index], currencyLabel: 'ج.م')),
      findsOneWidget,
    );
    stdout.writeln(
      'Footer metric ${labels[index]}: '
      '${tester.getRect(find.text(ArabicNumbers.formatMoney(values[index], currencyLabel: 'ج.م')))}',
    );
  }
}

void _expectFooterText(WidgetTester tester, String label, Money value) {
  expect(
    find.descendant(
      of: find.byKey(ValueKey('summary-metric-$label')),
      matching: find.text(label),
    ),
    findsOneWidget,
  );
  expect(
    find.descendant(
      of: find.byKey(ValueKey('summary-metric-$label')),
      matching: find.text(
        ArabicNumbers.formatMoney(value, currencyLabel: 'ج.م'),
      ),
    ),
    findsOneWidget,
  );
}

int _visibleKeys(WidgetTester tester, Iterable<String> keys) {
  var visible = 0;
  for (final key in keys) {
    final finder = find.byKey(ValueKey(key));
    if (!tester.any(finder)) continue;
    final rect = tester.getRect(finder);
    if (rect.top >= 0 && rect.bottom <= tester.view.physicalSize.height) {
      visible++;
    }
  }
  return visible;
}

Future<void> _seedDashboard(AppDatabase db) async {
  final masters = BackendReadRepository(db);
  final customerId = await masters.createParty(
    code: 'CUS-FINAL-001',
    name: 'محل الأمل',
    kind: 'customer',
  );
  await db
      .into(db.cashBalances)
      .insert(
        CashBalancesCompanion.insert(
          cashboxCode: 'main',
          balanceMinor: 125000,
          sourceSequence: 1,
        ),
      );
  await db
      .into(db.partyBalances)
      .insert(
        PartyBalancesCompanion.insert(
          partyId: Value(customerId),
          receivableMinor: const Value(87500),
          payableMinor: const Value(0),
          creditMinor: const Value(0),
          sourceSequence: 2,
        ),
      );
  await db
      .into(db.financialDailySummaries)
      .insert(
        FinancialDailySummariesCompanion.insert(
          businessDate: const Value(20261208),
          grossSalesMinor: const Value(134000),
          salesCashInflowMinor: const Value(50000),
          customerCollectionMinor: const Value(25000),
          purchaseNetMinor: const Value(90000),
          netCogsMinor: const Value(80000),
          updatedAtEpoch: 3,
        ),
      );
  for (var index = 0; index < 20; index++) {
    await db
        .into(db.documentSummaries)
        .insert(
          DocumentSummariesCompanion.insert(
            externalId: index.isEven
                ? 'فاتورة-بيع-${(index + 1).toString().padLeft(3, '0')}'
                : 'فاتورة-شراء-${(index + 1).toString().padLeft(3, '0')}',
            documentType: index.isEven ? 'sale' : 'purchase',
            businessDate: index >= 15 ? 20261208 : 20261207,
            effectiveAtEpoch: 1000 + index,
            postingSequence: index + 1,
            partyId: Value(customerId),
            totalMinor: 10000 + index,
            status: 'posted',
          ),
        );
  }
}

void _noop() {}

final class _ActiveGate implements ProtectedOperationGate {
  const _ActiveGate();

  @override
  Future<void> requireActive() async {}
}
