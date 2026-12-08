import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/backend_read_contracts.dart';
import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../features/activation/activation_providers.dart';
import '../../features/activation/activation_screen.dart';
import '../../features/accounts/accounts_screen.dart';
import '../../features/expenses/expense_editor_screen.dart';
import '../../features/home/home_dashboard_screen.dart';
import '../../features/operations/operations_screen.dart';
import '../../features/operations/operation_detail_screen.dart';
import '../../features/products/products_screen.dart';
import '../../features/purchases/purchase_detail_screen.dart';
import '../../features/purchases/purchase_editor_screen.dart';
import '../../features/purchases/purchase_history_screen.dart';
import '../../features/returns/return_editor_screen.dart';
import '../../features/reconciliation/reconciliation_screen.dart';
import '../../features/reports/reports_screen.dart';
import '../../features/sales/sale_editor_screen.dart';
import '../../features/quick_money/quick_money_editor.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/settings/backup_restore_screen.dart';
import '../../features/showcase/component_showcase_screen.dart';
import '../../features/showcase/database_proof_screen.dart';
import '../../features/showcase/editor_preview_screen.dart';
import '../../l10n/app_localizations.dart';
import '../../services/security/security_contracts.dart';
import '../bootstrap/app_providers.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Centralized GoRouter registry for Tagerly.
final appRouterProvider = Provider<GoRouter>((ref) {
  final devEnabled = ref.watch(devRoutesEnabledProvider);
  final refreshNotifier = ValueNotifier<int>(0);
  ref.onDispose(refreshNotifier.dispose);

  ref.listen<AsyncValue<ActivationStatus>>(
    activationStatusProvider,
    (_, _) => refreshNotifier.value++,
  );

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/home',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final location = state.matchedLocation;
      if (location.startsWith('/dev/')) return null;
      final isActive = ref
          .read(activationStatusProvider)
          .asData
          ?.value
          .isActive;
      final recoveryRoute = location == '/settings' || location == '/backup';
      if (isActive != true && location != '/activation' && !recoveryRoute) {
        return '/activation';
      }
      if (isActive == true && location == '/activation') {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/activation',
        builder: (context, state) =>
            ActivationScreen(onActivated: () => context.go('/home')),
      ),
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
                builder: (context, state) => const HomeDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/operations',
                builder: (context, state) => const OperationsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/inventory',
                builder: (context, state) => const ProductsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/accounts',
                builder: (context, state) => const AccountsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/operations/:id',
        builder: (context, state) {
          final entry = state.extra;
          if (entry is! DocumentHistoryEntry) {
            return Scaffold(
              body: Center(
                child: Text(AppLocalizations.of(context).errorBannerTitle),
              ),
            );
          }
          return OperationDetailScreen(entry: entry);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/purchases',
        builder: (context, state) {
          final l10n = AppLocalizations.of(context);
          return Scaffold(
            appBar: AppBar(title: Text(l10n.purchasesHistoryTitle)),
            body: const SafeArea(child: PurchaseHistoryScreen()),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/purchases/new',
        builder: (context, state) => const PurchaseEditorScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/purchases/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          if (id == null) {
            return const PurchaseHistoryScreen();
          }
          return PurchaseDetailScreen(documentId: id);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/sales/new',
        builder: (context, state) => const SaleEditorScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/returns/new',
        builder: (context, state) => const ReturnEditorScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/reports',
        builder: (context, state) => const ReportsScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/backup',
        builder: (context, state) => const BackupRestoreScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/collections/new',
        builder: (context, state) => const QuickMoneyEditorScreen(
          kind: QuickMoneyKind.customerCollection,
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/supplier-payments/new',
        builder: (context, state) =>
            const QuickMoneyEditorScreen(kind: QuickMoneyKind.supplierPayment),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/expenses/new',
        builder: (context, state) => const ExpenseEditorScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/accounts/:id',
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          return id == null
              ? const AccountsScreen()
              : AccountDetailScreen(partyId: id);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/reconciliation',
        builder: (context, state) => const ReconciliationScreen(),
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
