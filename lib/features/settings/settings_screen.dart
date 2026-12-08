import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/activation/activation_providers.dart';
import '../../l10n/app_localizations.dart';
import '../../design_system/tokens/app_spacing.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final activation = ref.watch(activationStatusProvider);
    final active = activation.asData?.value.isActive == true;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s8),
        children: [
          ListTile(
            leading: Icon(
              active ? Icons.verified_outlined : Icons.lock_outline,
            ),
            title: Text(l10n.settingsActivationTitle),
            subtitle: Text(
              active
                  ? l10n.settingsActivationActive
                  : l10n.settingsActivationInactive,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.insights_outlined),
            title: Text(l10n.settingsReports),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => context.push('/reports'),
          ),
          ListTile(
            leading: const Icon(Icons.fact_check_outlined),
            title: Text(l10n.settingsReconciliation),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => context.push('/reconciliation'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: Text(l10n.settingsBackupTitle),
            subtitle: Text(l10n.settingsBackupBody),
          ),
        ],
      ),
    );
  }
}
