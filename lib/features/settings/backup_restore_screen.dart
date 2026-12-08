import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/errors/app_error.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../../services/backup/android_backup_platform.dart';
import '../../services/backup/backup_contracts.dart';
import '../shared/app_failure_localizer.dart';

final backupHistoryProvider =
    FutureProvider.autoDispose<List<BackupHistoryEntry>>(
      (ref) async => (await ref.watch(backupServiceProvider.future)).history(),
    );

class BackupRestoreScreen extends ConsumerStatefulWidget {
  const BackupRestoreScreen({super.key});

  @override
  ConsumerState<BackupRestoreScreen> createState() =>
      _BackupRestoreScreenState();
}

class _BackupRestoreScreenState extends ConsumerState<BackupRestoreScreen> {
  String? _error;
  bool _pending = false;

  Future<void> _createBackup() async {
    if (_pending) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _pending = true;
      _error = null;
    });
    try {
      final service = await ref.read(backupServiceProvider.future);
      final secretStatus = await service.recoverySecretStatus();
      if (!secretStatus.configured) {
        final secret = await _askSecret(
          title: l10n.backupSetRecoverySecretTitle,
          confirmLabel: l10n.backupSaveSecretAction,
        );
        if (secret == null) return;
        await service.configureRecoverySecret(secret);
      }
      final result = await service.createManual();
      final saved = await AndroidBackupPlatform().save(result.file);
      if (!mounted) return;
      if (saved) {
        _showMessage(l10n.backupSavedSuccess);
      } else {
        _showMessage(l10n.backupShareHint);
      }
      ref.invalidate(backupHistoryProvider);
    } catch (error) {
      if (mounted) setState(() => _error = _message(error));
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  Future<void> _restoreBackup() async {
    if (_pending) return;
    final path = await AndroidBackupPlatform().pickBackup();
    if (path == null || !mounted) {
      if (mounted && !Platform.isAndroid) {
        _showMessage(AppLocalizations.of(context).backupAndroidOnly);
      }
      return;
    }
    final secret = await _askSecret(
      title: AppLocalizations.of(context).backupRecoverySecretTitle,
      confirmLabel: AppLocalizations.of(context).backupPreviewAction,
    );
    if (secret == null || !mounted) return;
    setState(() {
      _pending = true;
      _error = null;
    });
    try {
      final service = await ref.read(backupServiceProvider.future);
      final preview = await service.preview(
        backup: File(path),
        recoverySecret: secret,
      );
      if (!preview.valid) {
        throw ValidationFailure(preview.failureCode ?? 'backup_invalid');
      }
      if (!mounted) return;
      final confirmed = await _confirmRestore(preview);
      if (!confirmed) return;
      final database = await ref.read(productionDatabaseProvider.future);
      final destination = database.backingFile;
      final destinationKey = database.encryptionKey;
      if (destination == null || destinationKey == null) {
        throw ValidationFailure('encrypted_file_database_required');
      }
      final result = await service.restore(
        backup: File(path),
        recoverySecret: secret,
        destination: destination,
        destinationKey: destinationKey,
        confirmed: true,
        closeCurrent: database.close,
        reopen: () async {
          ref.invalidate(productionDatabaseProvider);
          await ref.read(productionDatabaseProvider.future);
        },
      );
      if (!result.replaced) {
        throw ValidationFailure(result.failureCode ?? 'restore_failed');
      }
      ref.invalidate(backupServiceProvider);
      ref.invalidate(licensedDatabaseSessionProvider);
      if (mounted) _showMessage(AppLocalizations.of(context).restoreSuccess);
    } catch (error) {
      if (mounted) setState(() => _error = _message(error));
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  Future<void> _shareLatest() async {
    final items = await ref.read(backupHistoryProvider.future);
    final latest = items.firstWhere(
      (item) => item.valid && item.kind == BackupKind.manual,
      orElse: () => throw ValidationFailure('backup_manual_missing'),
    );
    final shared = await AndroidBackupPlatform().share(latest.file);
    if (!mounted) return;
    _showMessage(
      shared
          ? AppLocalizations.of(context).backupSharedSuccess
          : AppLocalizations.of(context).backupAndroidOnly,
    );
  }

  Future<String?> _askSecret({
    required String title,
    required String confirmLabel,
  }) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          obscureText: true,
          textDirection: TextDirection.ltr,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(dialogContext).backupSecretLabel,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(AppLocalizations.of(dialogContext).cancelActionLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  Future<bool> _confirmRestore(RestorePreview preview) async {
    final l10n = AppLocalizations.of(context);
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(l10n.restoreConfirmTitle),
            content: Text(
              '${l10n.restoreConfirmBody}\n\n${l10n.backupSizeLabel}: ${_bytes(preview.bytes ?? 0)}',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(l10n.cancelActionLabel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(l10n.restoreConfirmAction),
              ),
            ],
          ),
        ) ??
        false;
  }

  String _message(Object error) =>
      AppFailureLocalizer.message(AppLocalizations.of(context), error);

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final history = ref.watch(backupHistoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.backupTitle),
        leading: IconButton(
          tooltip: l10n.backButtonTooltip,
          icon: const BackButtonIcon(),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.narrowGutter),
        children: [
          if (_error != null) ...[
            ErrorBanner(title: l10n.errorBannerTitle, body: _error!),
            const SizedBox(height: AppSpacing.s8),
          ],
          Text(
            l10n.backupSubtitle,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.s12),
          PrimaryButton(
            label: l10n.backupCreateAction,
            pendingLabel: l10n.actionPrimaryPending,
            isPending: _pending,
            onPressed: _createBackup,
            icon: Icons.save_outlined,
          ),
          const SizedBox(height: AppSpacing.s8),
          SecondaryButton(
            label: l10n.backupShareAction,
            icon: Icons.share_outlined,
            onPressed: _pending
                ? null
                : () async {
                    try {
                      await _shareLatest();
                    } catch (error) {
                      if (mounted) setState(() => _error = _message(error));
                    }
                  },
          ),
          const SizedBox(height: AppSpacing.s8),
          SecondaryButton(
            label: l10n.restoreAction,
            icon: Icons.restore_outlined,
            onPressed: _pending ? null : _restoreBackup,
          ),
          const SizedBox(height: AppSpacing.s16),
          Text(
            l10n.backupHistoryTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.s4),
          history.when(
            loading: () => LoadingState(label: l10n.loadingStateLabel),
            error: (error, _) => Text(_message(error)),
            data: (items) => items.isEmpty
                ? Text(l10n.backupHistoryEmpty)
                : Column(
                    children: [
                      for (final item in items)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            item.valid
                                ? Icons.verified_outlined
                                : Icons.warning_amber_outlined,
                          ),
                          title: Text(
                            item.kind == BackupKind.automatic
                                ? l10n.backupAutomaticLabel
                                : l10n.backupManualLabel,
                          ),
                          subtitle: Text(
                            item.valid
                                ? '${_date(item.createdAtEpoch)} • ${_bytes(item.bytes)}'
                                : l10n.backupInvalidLabel,
                          ),
                        ),
                    ],
                  ),
          ),
          const SizedBox(height: AppSpacing.s12),
          Text(
            l10n.backupRecoveryNote,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

String _bytes(int value) {
  if (value < 1024) return '$value B';
  return '${(value / 1024).toStringAsFixed(1)} KB';
}

String _date(int? epoch) {
  if (epoch == null) return '—';
  final date = DateTime.fromMillisecondsSinceEpoch(epoch);
  return ArabicNumbers.bidiIsolate(
    '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
  );
}
