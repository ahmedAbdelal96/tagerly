import 'dart:convert';
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/app/tagerly_app.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/features/activation/activation_providers.dart';
import 'package:tagerly/features/purchases/purchase_editor_controller.dart';
import 'package:tagerly/services/security/activation_service.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

import 'visual_font_loader.dart';

Future<String> _signTestToken({
  required Ed25519 algorithm,
  required KeyPair keyPair,
  required String installationId,
}) async {
  final payload = canonicalLicensePayload(
    productId: 'tagerly',
    installationId: installationId,
    licenseId: 'lic-ui-4-1',
    keyId: 'test-key-1',
    issuedAtEpoch: 1733529600,
    features: <String>['core'],
    version: 1,
  );
  final signature = await algorithm.sign(
    utf8.encode(payload),
    keyPair: keyPair,
  );
  return 'TGRL1.${base64UrlEncode(utf8.encode(payload))}.${base64UrlEncode(signature.bytes)}';
}

Future<void> _pumpFrames(WidgetTester tester, [int count = 8]) async {
  for (var i = 0; i < count; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 30)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
}

void main() {
  testWidgets(
    'Phase 4.1 E2E: activation -> dashboard -> products -> purchase with insufficient cash -> cash funding -> retry -> detail & history',
    (tester) async {
      await loadVisualTestFonts();
      late Directory tempDir;
      late AppDatabase db;
      late MemorySecureStorage storage;
      late LicenseVerifier verifier;
      late String validToken;

      await tester.runAsync(() async {
        tempDir = await Directory.systemTemp.createTemp('tagerly_p41_ui_');
        storage = MemorySecureStorage(installationId: 'ui-device-001');
        final algorithm = Ed25519();
        final keyPair = await algorithm.newKeyPair();
        final publicKey = await keyPair.extractPublicKey();
        verifier = LicenseVerifier(publicKey: publicKey.bytes);
        validToken = await _signTestToken(
          algorithm: algorithm,
          keyPair: keyPair,
          installationId: 'ui-device-001',
        );
        final key = await storage.databaseKey(existingDatabase: false);
        db = AppDatabase.encryptedFile(
          file: File(p.join(tempDir.path, 'tagerly.db')),
          passphrase: key,
          runInBackground: false,
        );
      });

      addTearDown(() async {
        await db.close();
        try {
          if (tempDir.existsSync()) {
            tempDir.deleteSync(recursive: true);
          }
        } on FileSystemException {
          // Windows may briefly hold the deleted WAL handle after close.
        }
      });

      final container = ProviderContainer(
        overrides: [
          secureStorageProvider.overrideWithValue(storage),
          licenseVerifierProvider.overrideWithValue(verifier),
          productionDatabaseProvider.overrideWith((ref) async => db),
        ],
      );
      addTearDown(container.dispose);

      tester.view.physicalSize = const Size(390, 884);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const RepaintBoundary(
            key: ValueKey('purchase-visual-capture-root'),
            child: TagerlyApp(),
          ),
        ),
      );
      await _pumpFrames(tester);

      // 1. Starts on ActivationScreen because not activated.
      expect(find.text('تفعيل تاجرلي'), findsWidgets);
      expect(find.textContaining('ui-device-001'), findsOneWidget);

      // Rejects invalid token.
      await tester.enterText(find.byType(TextField).first, 'TGRL1.bad.token');
      await _tapVisible(tester, find.text('تفعيل التطبيق'));
      await _pumpFrames(tester);
      expect(
        find.text('كود التفعيل غير صحيح أو لا يخص هذا الجهاز.'),
        findsOneWidget,
      );

      // Accepts valid signed token and navigates to HomeDashboardScreen.
      await tester.enterText(find.byType(TextField).first, validToken);
      await _tapVisible(tester, find.text('تفعيل التطبيق'));
      await _pumpFrames(tester, 12);

      expect(
        container.read(activationControllerProvider).value?.isActive,
        isTrue,
      );
      await _pumpFrames(tester, 8);
      expect(find.text('الفلوس اللي معاك'), findsWidgets);
      expect(find.text('شراء جديد'), findsWidgets);

      // 2. Navigate to Inventory (Products) tab and create a product.
      await tester.tap(find.text('البضاعة'));
      await _pumpFrames(tester, 10);
      expect(find.text('البضاعة والأصناف'), findsOneWidget);

      await tester.tap(find.text('صنف جديد').first);
      await _pumpFrames(tester);

      Future<Finder> productTextField(String key) async {
        return find.descendant(
          of: find.byKey(ValueKey(key)),
          matching: find.byType(TextField),
        );
      }

      await tester.enterText(
        await productTextField('product-code-input'),
        'P-101',
      );
      await tester.enterText(
        await productTextField('product-name-input'),
        'زيت عباد 1 لتر',
      );
      await tester.enterText(
        await productTextField('product-unit-input'),
        'زجاجة',
      );
      await tester.enterText(
        await productTextField('product-purchase-price-input'),
        '45',
      );
      await tester.tap(find.text('حفظ الصنف'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await _pumpFrames(tester, 10);

      expect(find.text('زيت عباد 1 لتر'), findsOneWidget);
      expect(find.textContaining('45'), findsWidgets);

      // 3. Open PurchaseEditorScreen via Operations tab -> New Purchase.
      await tester.tap(find.text('العمليات'));
      await _pumpFrames(tester, 10);
      await tester.tap(find.text('شراء جديد').first);
      await _pumpFrames(tester, 10);
      expect(find.text('فاتورة شراء جديدة'), findsOneWidget);

      // Quick-add a supplier.
      await tester.tap(
        find.byKey(const ValueKey('purchase-supplier-selector')),
      );
      await _pumpFrames(tester, 10);
      await tester.tap(find.text('مورد جديد'));
      await _pumpFrames(tester);

      final supplierFields = find.descendant(
        of: find.byType(BottomSheet).last,
        matching: find.byType(TextField),
      );
      await tester.enterText(supplierFields.at(0), 'شركة النيل للتوريدات');
      await tester.tap(find.text('حفظ المورد'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await _pumpFrames(tester, 10);

      expect(find.text('شركة النيل للتوريدات'), findsOneWidget);

      // Add product line from picker.
      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey('purchase-empty-add-line')),
          matching: find.byType(OutlinedButton),
        ),
      );
      await _pumpFrames(tester, 10);
      await _tapVisible(
        tester,
        find.byKey(const ValueKey('purchase-product-P-101')),
      );
      await tester.pumpAndSettle();

      // Verify prefilled price (45) and line presence.
      expect(find.text('زيت عباد 1 لتر'), findsOneWidget);
      expect(find.byType(BottomSheet), findsNothing);
      await expectLater(
        find.byKey(const ValueKey('purchase-visual-capture-root')),
        matchesGoldenFile(
          '../../artifacts/visual_qa/purchase/purchase_flutter_390x884.png',
        ),
      );
      // Keep the remainder of this end-to-end flow at the binding's normal
      // desktop test size; the 390dp viewport is only for the visual capture.
      tester.view.physicalSize = const Size(800, 600);

      // Try saving with default cashFull when cash is 0 -> InsufficientCashFailure.
      await _tapVisible(
        tester,
        find.descendant(
          of: find.byKey(const ValueKey('sticky-save-button')),
          matching: find.byType(FilledButton),
        ),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await _pumpFrames(tester, 10);

      expect(find.text('الفلوس اللي معاك غير كافية'), findsOneWidget);
      final preservedOpId = container
          .read(purchaseEditorProvider)
          .pendingOperationId;
      expect(preservedOpId, isNotNull);

      // Add cash funding from the inline banner CTA.
      await tester.tap(find.text('إضافة رصيد للخزنة'));
      await _pumpFrames(tester);

      final cashField = find.descendant(
        of: find.byType(BottomSheet),
        matching: find.byType(TextField),
      );
      await tester.enterText(cashField.first, '500');
      await tester.tap(find.text('إضافة للخزنة'));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await _pumpFrames(tester, 10);

      // Retry purchase save — same operationId is preserved and succeeds.
      expect(
        container.read(purchaseEditorProvider).pendingOperationId,
        preservedOpId,
      );
      await _tapVisible(
        tester,
        find.descendant(
          of: find.byKey(const ValueKey('sticky-save-button')),
          matching: find.byType(FilledButton),
        ),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 120)),
      );
      await _pumpFrames(tester, 12);

      // Navigated to PurchaseDetailScreen.
      expect(find.text('تفاصيل فاتورة الشراء'), findsOneWidget);
      expect(find.text('زيت عباد 1 لتر'), findsOneWidget);

      // Verify persisted stock & document count in DB.
      final history = await tester.runAsync(
        () =>
            BackendReadRepository(db)
                .fetchDocumentHistory(documentType: 'purchase'),
      );
      expect(history!.items, hasLength(1));
      expect(history.items.first.totalMinor, 4500);
    },
  );

  testWidgets(
    'HomeDashboardScreen renders without overflow at 320dp and 200% text scale',
    (tester) async {
      late AppDatabase db;
      await tester.runAsync(() async {
        db = AppDatabase.inMemory();
      });
      addTearDown(db.close);

      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      Future<void> pumpHome(double width, double height, double scale) async {
        tester.view.physicalSize = Size(width, height);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              secureStorageProvider.overrideWithValue(
                MemorySecureStorage(installationId: 'dash-320'),
              ),
              activationStatusProvider.overrideWith(
                (ref) async =>
                    const ActivationStatus(state: ActivationState.active),
              ),
              productionDatabaseProvider.overrideWith((ref) async => db),
              licensedDatabaseSessionProvider.overrideWith((ref) async {
                final database = await ref.watch(
                  productionDatabaseProvider.future,
                );
                return LicensedDatabaseSession(
                  database: database,
                  gate: const _TestActiveGate(),
                );
              }),
            ],
            child: MediaQuery(
              data: MediaQueryData(
                size: Size(width, height),
                textScaler: TextScaler.linear(scale),
              ),
              child: const TagerlyApp(),
            ),
          ),
        );
        await _pumpFrames(tester, 10);
        expect(tester.takeException(), isNull);
      }

      for (final width in [320.0, 360.0, 390.0, 430.0]) {
        await pumpHome(width, 884, 1);
        await expectLater(
          find.byType(TagerlyApp),
          matchesGoldenFile(
            '../../artifacts/visual_qa/compact-v3/home/home-${width.toInt()}x884.png',
          ),
        );
      }
      await pumpHome(320, 760, 2);
    },
  );
}

class _TestActiveGate implements ProtectedOperationGate {
  const _TestActiveGate();

  @override
  Future<void> requireActive() async {}
}
