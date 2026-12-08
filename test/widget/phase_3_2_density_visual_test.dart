import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart';
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_contracts.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/sales_read_contracts.dart';
import 'package:tagerly/design_system/components/app_indicators.dart';
import 'package:tagerly/features/home/home_dashboard_screen.dart';
import 'package:tagerly/features/operations/operations_screen.dart';
import 'package:tagerly/features/purchases/purchase_editor_controller.dart';
import 'package:tagerly/features/purchases/purchase_editor_screen.dart';
import 'package:tagerly/features/sales/sale_editor_controller.dart';
import 'package:tagerly/features/sales/sale_editor_screen.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';
import 'package:tagerly/design_system/theme/tagerly_theme.dart';
import 'package:tagerly/l10n/app_localizations.dart';

import 'visual_font_loader.dart';

void main() {
  testWidgets('captures compact-v4 populated home and operations', (
    tester,
  ) async {
    await loadVisualTestFonts();
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    await _seedHistory(db, count: 20);
    final container = _container(db);
    addTearDown(container.dispose);

    await _pump(
      tester,
      container,
      const Scaffold(body: HomeDashboardScreen()),
      const Size(390, 884),
    );
    for (final width in [320.0, 360.0, 390.0, 430.0]) {
      tester.view.physicalSize = Size(width, 884);
      await tester.pump(const Duration(milliseconds: 100));
      await _settle(tester);
      await expectLater(
        find.byType(HomeDashboardScreen),
        matchesGoldenFile(
          '../../artifacts/visual_qa/compact-v4/home-${width.toInt()}x884.png',
        ),
      );
      for (final label in ['بيع', 'شراء', 'تحصيل', 'مصروف', 'مرتجع', 'جرد']) {
        expect(
          find.descendant(
            of: find.byType(QuickActionTile),
            matching: find.text(label),
          ),
          findsOneWidget,
        );
      }
    }

    await _pump(
      tester,
      container,
      const Scaffold(body: OperationsScreen()),
      const Size(390, 884),
    );
    await _settle(tester);
    expect(container.read(operationsProvider).items, hasLength(20));
    expect(find.byIcon(Icons.tune_outlined), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNothing);
    await expectLater(
      find.byType(OperationsScreen),
      matchesGoldenFile(
        '../../artifacts/visual_qa/compact-v4/operations-390x884.png',
      ),
    );
  });

  testWidgets(
    'captures ten-line purchase and sale editors with complete footer values',
    (tester) async {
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
            code: 'P-${index + 1}',
            name: 'صنف اختبار ${index + 1}',
            baseUnitCode: 'قطعة',
            purchasePriceMinor: 1000 + (index * 100),
            purchasePriceUnitCode: 'قطعة',
          ),
        );
      }
      await tester.pump();
      final purchaseState = purchaseContainer.read(purchaseEditorProvider);
      expect(purchaseState.lines, hasLength(10));
      expect(find.text('صافي الفاتورة'), findsOneWidget);
      expect(find.textContaining('145'), findsWidgets);
      final purchaseHeight = tester
          .getSize(find.byKey(ValueKey(purchaseState.lines.first.sourceLineId)))
          .height;
      await expectLater(
        find.byType(PurchaseEditorScreen),
        matchesGoldenFile(
          '../../artifacts/visual_qa/compact-v4/purchase-390x884.png',
        ),
      );

      final saleDb = AppDatabase.inMemory();
      addTearDown(saleDb.close);
      final saleRepo = BackendReadRepository(saleDb);
      await saleRepo.createPriceList(
        code: 'RETAIL',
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
            code: 'P-${index + 1}',
            name: 'صنف اختبار ${index + 1}',
            unitCode: 'قطعة',
            price: Money(1000 + (index * 100)),
            availableQuantity: Quantity(100000),
          ),
        );
      }
      await tester.pump();
      final saleState = saleContainer.read(saleEditorProvider);
      expect(saleState.lines, hasLength(10));
      expect(
        find.text(l10nText(tester, (l10n) => l10n.saleNetSummaryLabel)),
        findsOneWidget,
      );
      expect(find.textContaining('145'), findsWidgets);
      final saleHeight = tester
          .getSize(find.byKey(ValueKey(saleState.lines.first.sourceLineId)))
          .height;
      await expectLater(
        find.byType(SaleEditorScreen),
        matchesGoldenFile(
          '../../artifacts/visual_qa/compact-v4/sale-390x884.png',
        ),
      );
      stdout.writeln(
        'Phase 3.2 visual measurements: purchaseLine=${purchaseHeight.toStringAsFixed(1)}dp, '
        'saleLine=${saleHeight.toStringAsFixed(1)}dp, visibleViewport=390x884, '
        'purchaseLines=10, saleLines=10, stickyFooter=compact',
      );
    },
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
  Size size,
) async {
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
        home: child,
      ),
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  for (var index = 0; index < 12; index++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _seedHistory(AppDatabase db, {required int count}) async {
  final party = await BackendReadRepository(db)
      .createParty(code: 'VIS-001', name: 'محل الاختبار', kind: 'customer');
  for (var index = 0; index < count; index++) {
    await db
        .into(db.documentSummaries)
        .insert(
          DocumentSummariesCompanion.insert(
            externalId: 'visual-${index + 1}',
            documentType: index.isEven ? 'sale' : 'purchase',
            businessDate: 20261208,
            effectiveAtEpoch: 1700000000 + index,
            postingSequence: index + 1,
            partyId: Value(party),
            totalMinor: 10000 + index,
            status: 'posted',
          ),
        );
  }
}

String l10nText(
  WidgetTester tester,
  String Function(AppLocalizations) selector,
) => selector(AppLocalizations.of(tester.element(find.byType(Scaffold).first)));

final class _ActiveGate implements ProtectedOperationGate {
  const _ActiveGate();

  @override
  Future<void> requireActive() async {}
}
