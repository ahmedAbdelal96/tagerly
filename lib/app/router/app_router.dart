import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../features/shell/tab_placeholders.dart';
import '../../features/showcase/component_showcase_screen.dart';
import '../../features/showcase/database_proof_screen.dart';
import '../../features/showcase/editor_preview_screen.dart';
import '../../l10n/app_localizations.dart';
import '../bootstrap/app_providers.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Centralized GoRouter registry for Tagerly.
final appRouterProvider = Provider<GoRouter>((ref) {
  final devEnabled = ref.watch(devRoutesEnabledProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainNavigationShell(
            currentIndex: navigationShell.currentIndex,
            onSelectTab: (index) {
              navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              );
            },
            body: navigationShell,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePlaceholderScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/operations',
                builder: (context, state) {
                  final l10n = AppLocalizations.of(context);
                  return SectionPlaceholderScreen(
                    title: l10n.operationsPlaceholderTitle,
                    body: l10n.operationsPlaceholderBody,
                    icon: Icons.receipt_long_outlined,
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/inventory',
                builder: (context, state) {
                  final l10n = AppLocalizations.of(context);
                  return SectionPlaceholderScreen(
                    title: l10n.inventoryPlaceholderTitle,
                    body: l10n.inventoryPlaceholderBody,
                    icon: Icons.inventory_2_outlined,
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/accounts',
                builder: (context, state) {
                  final l10n = AppLocalizations.of(context);
                  return SectionPlaceholderScreen(
                    title: l10n.accountsPlaceholderTitle,
                    body: l10n.accountsPlaceholderBody,
                    icon: Icons.account_balance_wallet_outlined,
                  );
                },
              ),
            ],
          ),
        ],
      ),
      if (devEnabled) ...[
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/dev/showcase',
          builder: (context, state) => const ComponentShowcaseScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/dev/database-proof',
          builder: (context, state) => const DatabaseProofScreen(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/dev/editor-preview',
          builder: (context, state) => const EditorPreviewScreen(),
        ),
      ],
    ],
  );
});
