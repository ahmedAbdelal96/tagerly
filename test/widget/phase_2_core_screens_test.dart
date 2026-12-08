import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/app/router/app_router.dart';
import 'package:tagerly/app/tagerly_app.dart';
import 'package:tagerly/core/money/money.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/sales_read_contracts.dart';
import 'package:tagerly/features/activation/activation_providers.dart';
import 'package:tagerly/features/returns/return_editor_screen.dart';
import 'package:tagerly/features/sales/sale_editor_controller.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

Future<void> _loadCairo() async {
  final loader = FontLoader('Cairo')
    ..addFont(rootBundle.load('assets/fonts/Cairo-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Cairo-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Cairo-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Cairo-Bold.ttf'));
  await loader.load();
}

Future<void> _wait(WidgetTester tester, [int count = 8]) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  testWidgets(
    'Phase 2 core screens render Arabic home, sale and return routes',
    (tester) async {
      await _loadCairo();
      tester.view.physicalSize = const Size(390, 884);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final db = AppDatabase.inMemory();
      final masters = BackendReadRepository(db);
      final productId = await masters.createProduct(
        code: 'SKU-001',
        name: 'زيت عباد الشمس',
        baseUnitCode: 'زجاجة',
      );
      await masters.createStockLocation(
        code: 'MAIN',
        name: 'المخزن الرئيسي',
        isDefault: true,
      );
      final priceListId = await masters.createPriceList(
        code: 'retail',
        name: 'تجزئة',
        kind: 'retail',
        currencyCode: 'EGP',
      );
      await masters.setPriceListEntry(
        priceListId: priceListId,
        productId: productId,
        unitCode: 'زجاجة',
        priceMinor: 60000,
      );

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
      await _wait(tester, 12);
      expect(find.text('بيع جديد'), findsWidgets);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile('../../artifacts/visual_qa/home/flutter-actual.png'),
      );

      await tester.tap(find.text('بيع جديد').first);
      await _wait(tester, 12);
      expect(find.text('بيع جديد'), findsOneWidget);
      container
          .read(saleEditorProvider.notifier)
          .addProductLine(
            SaleProductPickerItem(
              productId: productId,
              code: 'SKU-001',
              name: 'زيت عباد الشمس',
              unitCode: 'زجاجة',
              price: const Money(60000),
              availableQuantity: Quantity.fromWhole(12),
            ),
          );
      await tester.pump();
      expect(find.text('زيت عباد الشمس'), findsOneWidget);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile('../../artifacts/visual_qa/sales/flutter-actual.png'),
      );

      container.read(appRouterProvider).go('/returns/new');
      await _wait(tester, 6);
      await tester.tap(find.text('مرتجع للمورد').first);
      await _wait(tester, 10);
      expect(find.byType(ReturnEditorScreen), findsOneWidget);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile(
          '../../artifacts/visual_qa/returns/flutter-actual.png',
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
