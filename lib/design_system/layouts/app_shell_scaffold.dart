import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../tokens/app_spacing.dart';

/// Four-tab RTL navigation shell for Tagerly.
///
/// Preserves tab state via [body] (e.g. GoRouter `StatefulNavigationShell`)
/// and routes Android back presses from secondary tabs back to the home tab.
class MainNavigationShell extends StatelessWidget {
  const MainNavigationShell({
    super.key,
    required this.currentIndex,
    required this.onSelectTab,
    required this.body,
  });

  final int currentIndex;
  final ValueChanged<int> onSelectTab;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PopScope(
      canPop: currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && currentIndex != 0) {
          onSelectTab(0);
        }
      },
      child: Scaffold(
        body: SafeArea(child: body),
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: onSelectTab,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: l10n.tabHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.receipt_long_outlined),
              selectedIcon: const Icon(Icons.receipt_long),
              label: l10n.tabOperations,
            ),
            NavigationDestination(
              icon: const Icon(Icons.inventory_2_outlined),
              selectedIcon: const Icon(Icons.inventory_2),
              label: l10n.tabInventory,
            ),
            NavigationDestination(
              icon: const Icon(Icons.account_balance_wallet_outlined),
              selectedIcon: const Icon(Icons.account_balance_wallet),
              label: l10n.tabAccounts,
            ),
          ],
        ),
      ),
    );
  }
}

/// Focused full-screen editor scaffold with directional back and sticky bottom bar.
class EditorScaffold extends StatelessWidget {
  const EditorScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.bottomBar,
    this.onBack,
  });

  final String title;
  final Widget body;
  final Widget bottomBar;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          tooltip: l10n.backButtonTooltip,
          icon: const BackButtonIcon(),
          onPressed: onBack ?? () => Navigator.of(context).maybePop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: body),
            Material(
              color: theme.colorScheme.surface,
              elevation: 2,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
                ),
                padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
                child: bottomBar,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
