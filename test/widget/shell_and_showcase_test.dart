import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/app/tagerly_app.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/database/proof_database.dart';
import 'package:tagerly/design_system/components/app_buttons.dart';
import 'package:tagerly/design_system/components/app_inputs.dart';
import 'package:tagerly/design_system/theme/tagerly_theme.dart';
import 'package:tagerly/features/activation/activation_providers.dart';
import 'package:tagerly/features/showcase/component_showcase_screen.dart';
import 'package:tagerly/l10n/app_localizations.dart';
import 'package:tagerly/services/security/licensed_database_session.dart';
import 'package:tagerly/services/security/security_contracts.dart';

Widget _wrapWithApp(
  Widget child, {
  Size size = const Size(360, 760),
  double textScale = 1.0,
}) {
  return MediaQuery(
    data: MediaQueryData(size: size, textScaler: TextScaler.linear(textScale)),
    child: MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: TagerlyTheme.light(),
      home: child,
    ),
  );
}

void main() {
  testWidgets('TagerlyApp boots in Arabic RTL with four navigation tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          secureStorageProvider.overrideWithValue(
            MemorySecureStorage(installationId: 'test-shell'),
          ),
          activationStatusProvider.overrideWith(
            (ref) async => const ActivationStatus(state: ActivationState.active),
          ),
          productionDatabaseProvider.overrideWith((ref) async {
            final db = AppDatabase.inMemory();
            ref.onDispose(db.close);
            return db;
          }),
          licensedDatabaseSessionProvider.overrideWith((ref) async {
            final db = await ref.watch(productionDatabaseProvider.future);
            return LicensedDatabaseSession(
              database: db,
              gate: const _AlwaysActiveGate(),
            );
          }),
          proofDatabaseProvider.overrideWith((ref) async {
            final db = ProofDatabase.inMemory();
            ref.onDispose(db.close);
            return db;
          }),
        ],
        child: const TagerlyApp(),
      ),
    );
    await tester.pumpAndSettle();

    final navBar = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(
      Directionality.of(tester.element(find.byType(NavigationBar))),
      TextDirection.rtl,
    );
    expect(navBar.destinations.length, 4);

    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('العمليات'), findsOneWidget);
    expect(find.text('البضاعة'), findsOneWidget);
    expect(find.text('الحسابات'), findsOneWidget);

    await tester.tap(find.text('العمليات'));
    await tester.pumpAndSettle();
    expect(find.text('العمليات'), findsWidgets);

    await tester.tap(find.text('البضاعة'));
    await tester.pumpAndSettle();
    expect(find.text('البضاعة'), findsWidgets);

    await tester.tap(find.text('الحسابات'));
    await tester.pumpAndSettle();
    expect(find.text('الحسابات'), findsWidgets);
  });

  for (final width in [320.0, 360.0, 412.0]) {
    testWidgets(
      'ComponentShowcaseScreen renders without overflow at ${width.toInt()}dp and 200% text scale',
      (tester) async {
        tester.view.physicalSize = Size(width, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          _wrapWithApp(
            const ComponentShowcaseScreen(),
            size: Size(width, 800),
            textScale: 2.0,
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('معرض المكونات — تطوير فقط'), findsNWidgets(2));
      },
    );
  }

  testWidgets(
    'PrimaryButton blocks repeated taps when pending and meets 52dp',
    (tester) async {
      var tapCount = 0;
      await tester.pumpWidget(
        _wrapWithApp(
          Scaffold(
            body: Column(
              children: [
                PrimaryButton(
                  label: 'حفظ الفاتورة',
                  isPending: false,
                  onPressed: () => tapCount++,
                ),
                PrimaryButton(
                  label: 'جاري الحفظ...',
                  isPending: true,
                  onPressed: () => tapCount++,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      final firstBtnSize = tester.getSize(find.byType(FilledButton).first);
      expect(firstBtnSize.height, greaterThanOrEqualTo(52));

      await tester.tap(find.text('حفظ الفاتورة'));
      await tester.tap(find.text('جاري الحفظ...'));
      expect(tapCount, 1);
    },
  );

  testWidgets('MoneyInput normalizes Arabic-Indic digits and blank != zero', (
    tester,
  ) async {
    Object? lastValue = 'unset';
    await tester.pumpWidget(
      _wrapWithApp(
        Scaffold(
          body: MoneyInput(
            label: 'المبلغ المستلم',
            onChanged: (v) => lastValue = v,
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '٢٥٠٫٥٠');
    await tester.pump();
    expect(lastValue.toString(), 'Money(25050)');

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(lastValue, isNull);
  });
}

class _AlwaysActiveGate implements ProtectedOperationGate {
  const _AlwaysActiveGate();

  @override
  Future<void> requireActive() async {}
}
