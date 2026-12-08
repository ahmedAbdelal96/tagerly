import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../design_system/theme/tagerly_theme.dart';
import '../l10n/app_localizations.dart';
import 'router/app_router.dart';
import '../features/security/app_lock_gate.dart';

/// Root Material 3 application widget for Tagerly (Arabic-first RTL).
class TagerlyApp extends ConsumerWidget {
  const TagerlyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: TagerlyTheme.light(),
      themeMode: ThemeMode.light,
      routerConfig: router,
      builder: (context, child) => AppLockGate(child: child),
    );
  }
}
