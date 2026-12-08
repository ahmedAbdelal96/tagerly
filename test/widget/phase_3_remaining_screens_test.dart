import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/app/router/app_router.dart';
import 'package:tagerly/app/tagerly_app.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/features/activation/activation_providers.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

import 'visual_font_loader.dart';

Future<void> _wait(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  testWidgets('Phase 3 remaining screens render compact Arabic states', (
    tester,
  ) async {
    await loadVisualTestFonts();
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final db = AppDatabase.inMemory();
    final masters = BackendReadRepository(db);
    await masters.createParty(
      code: 'CUS-001',
      name: 'محل النور',
      kind: 'customer',
    );
    await masters.createParty(
      code: 'SUP-001',
      name: 'مخازن البركة',
      kind: 'supplier',
    );
    await masters.createProduct(
      code: 'OIL-001',
      name: 'زيت عباد الشمس',
      baseUnitCode: 'زجاجة',
      defaultPurchasePriceMinor: 18000,
    );
    await masters.createStockLocation(
      code: 'MAIN',
      name: 'العربية',
      isDefault: true,
    );

    final container = ProviderContainer(
      overrides: [
        secureStorageProvider.overrideWithValue(
          MemorySecureStorage(installationId: 'phase-3-ui'),
        ),
        activationStatusProvider.overrideWith(
          (ref) async => const ActivationStatus(state: ActivationState.active),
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
    await _wait(tester);
    final router = container.read(appRouterProvider);
    for (final route in [
      'operations',
      'inventory',
      'accounts',
      'reports',
      'reconciliation',
      'settings',
    ]) {
      router.go('/$route');
      await _wait(tester);
      await expectLater(
        find.byType(TagerlyApp),
        matchesGoldenFile(
          '../../artifacts/visual_qa/v2/$route/flutter-actual.png',
        ),
      );
    }
  });
}

final class _AlwaysActiveGate implements ProtectedOperationGate {
  const _AlwaysActiveGate();

  @override
  Future<void> requireActive() async {}
}
