import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tagerly/app/bootstrap/app_providers.dart';
import 'package:tagerly/features/activation/activation_providers.dart';
import 'package:tagerly/features/activation/activation_screen.dart';
import 'package:tagerly/features/settings/backup_restore_screen.dart';
import 'package:tagerly/l10n/app_localizations.dart';
import 'package:tagerly/design_system/theme/tagerly_theme.dart';
import 'package:tagerly/services/backup/backup_contracts.dart';
import 'package:tagerly/services/security/security_contracts.dart';

import 'visual_font_loader.dart';

void main() {
  testWidgets('captures activation and backup protection screens', (
    tester,
  ) async {
    await loadVisualTestFonts();
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final storage = MemorySecureStorage(installationId: 'phase-5-visual');
    await tester.pumpWidget(
      _TestApp(
        overrides: [
          secureStorageProvider.overrideWithValue(storage),
          activationRequestProvider.overrideWith(
            (ref) async => const ActivationRequest(
              productId: 'tagerly',
              installationId: 'phase-5-visual',
              requestVersion: 1,
            ),
          ),
          activationStatusProvider.overrideWith(
            (ref) async =>
                const ActivationStatus(state: ActivationState.notActivated),
          ),
          backupHistoryProvider.overrideWith((ref) async => const []),
        ],
        child: const ActivationScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(
        '../../artifacts/visual_qa/phase-5/activation-390x884.png',
      ),
    );
    final backupFile = File(
      p.join(
        'artifacts',
        'visual_qa',
        'phase-5',
        'manual-fixture.tagerlybackup',
      ),
    );
    await tester.pumpWidget(
      _TestApp(
        overrides: [
          secureStorageProvider.overrideWithValue(storage),
          activationRequestProvider.overrideWith(
            (ref) async => const ActivationRequest(
              productId: 'tagerly',
              installationId: 'phase-5-visual',
              requestVersion: 1,
            ),
          ),
          activationStatusProvider.overrideWith(
            (ref) async =>
                const ActivationStatus(state: ActivationState.notActivated),
          ),
          backupHistoryProvider.overrideWith(
            (ref) async => [
              BackupHistoryEntry(
                file: backupFile,
                kind: BackupKind.manual,
                bytes: 24576,
                createdAtEpoch: DateTime(2026, 12, 8, 4).millisecondsSinceEpoch,
                schemaVersion: 13,
                valid: true,
              ),
            ],
          ),
        ],
        child: const BackupRestoreScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../../artifacts/visual_qa/phase-5/backup-390x884.png'),
    );
  });
}

class _TestApp extends StatelessWidget {
  const _TestApp({required this.overrides, required this.child});

  final List<dynamic> overrides;
  final Widget child;

  @override
  Widget build(BuildContext context) => ProviderScope(
    overrides: overrides.cast(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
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
