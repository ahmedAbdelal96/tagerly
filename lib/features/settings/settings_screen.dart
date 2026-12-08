import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/activation/activation_providers.dart';
import '../../app/bootstrap/app_providers.dart';
import '../../l10n/app_localizations.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../services/backup/android_backup_platform.dart';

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
            subtitle: Text(
              '${l10n.settingsBackupBody}\n${l10n.settingsBackupSchedule}',
            ),
            trailing: const Icon(Icons.chevron_left),
            onTap: () => context.push('/backup'),
          ),
          ListTile(
            leading: const Icon(Icons.bug_report_outlined),
            title: Text(l10n.diagnosticsShareAction),
            subtitle: Text(l10n.diagnosticsShareHint),
            trailing: const Icon(Icons.share_outlined),
            onTap: () => _shareDiagnostics(context, ref),
          ),
          Consumer(
            builder: (context, ref, _) {
              final lock = ref.watch(appLockStatusProvider);
              return ListTile(
                leading: const Icon(Icons.lock_outline),
                title: Text(l10n.settingsLockTitle),
                subtitle: Text(
                  lock.asData?.value.enabled == true
                      ? l10n.settingsLockEnabled
                      : l10n.settingsLockDisabled,
                ),
                trailing: const Icon(Icons.chevron_left),
                onTap: () => _showLockDialog(context, ref),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.settingsVersionTitle),
            subtitle: const Text('0.1.0+1'),
          ),
        ],
      ),
    );
  }
}

Future<void> _shareDiagnostics(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  try {
    final log = await ref.read(diagnosticLogServiceProvider).export();
    final shared = await AndroidBackupPlatform().shareDiagnostics(log);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          shared ? l10n.diagnosticsSharedSuccess : l10n.diagnosticsAndroidOnly,
        ),
      ),
    );
  } on Object {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.diagnosticsExportFailed)));
  }
}

Future<void> _showLockDialog(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final service = ref.read(appLockServiceProvider);
  final status = await service.status();
  if (!context.mounted) return;
  final pin = TextEditingController();
  final confirm = TextEditingController();
  var timeout = status.timeoutMinutes;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(
          status.enabled ? l10n.settingsLockTitle : l10n.lockSetupTitle,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: pin,
              obscureText: true,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l10n.lockPinLabel),
            ),
            if (!status.enabled) ...[
              const SizedBox(height: AppSpacing.s8),
              TextField(
                controller: confirm,
                obscureText: true,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.lockConfirmPinLabel,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.s8),
            DropdownButtonFormField<int>(
              initialValue: timeout,
              items: [
                for (final value in [1, 5, 15])
                  DropdownMenuItem(
                    value: value,
                    child: Text('$value ${l10n.lockMinutesLabel}'),
                  ),
              ],
              onChanged: (value) => setState(() => timeout = value ?? 5),
              decoration: InputDecoration(labelText: l10n.lockTimeoutLabel),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancelActionLabel),
          ),
          if (status.enabled)
            TextButton(
              onPressed: () async {
                try {
                  await service.disable(pin.text);
                  if (dialogContext.mounted) Navigator.pop(dialogContext, true);
                } catch (_) {}
              },
              child: Text(l10n.lockDisableAction),
            ),
          FilledButton(
            onPressed: () async {
              try {
                if (!status.enabled && pin.text != confirm.text) {
                  throw const FormatException('pin_mismatch');
                }
                if (status.enabled) {
                  final ok = await service.verify(pin.text);
                  if (!ok) throw const FormatException('pin_invalid');
                  await service.setTimeout(timeout);
                } else {
                  await service.configure(pin.text, timeoutMinutes: timeout);
                }
                if (dialogContext.mounted) Navigator.pop(dialogContext, true);
              } catch (_) {}
            },
            child: Text(l10n.lockSaveAction),
          ),
        ],
      ),
    ),
  );
  pin.dispose();
  confirm.dispose();
  if (result == true) ref.invalidate(appLockStatusProvider);
}
