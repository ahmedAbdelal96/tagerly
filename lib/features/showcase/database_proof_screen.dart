import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';

/// Development-only screen showing the isolated Drift/SQLite health proof.
class DatabaseProofScreen extends ConsumerWidget {
  const DatabaseProofScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final healthAsync = ref.watch(databaseHealthProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.databaseProofTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
          children: [
            Text(l10n.databaseProofSubtitle, style: theme.textTheme.bodyMedium),
            const SizedBox(height: AppSpacing.s16),
            healthAsync.when(
              loading: () => LoadingState(label: l10n.loadingStateLabel),
              error: (error, _) => ErrorBanner(
                title: l10n.databaseStatusError,
                body: error.toString(),
                retryLabel: l10n.retryAction,
                onRetry: () => ref.invalidate(databaseHealthProvider),
              ),
              data: (health) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StatusLabel(
                          label: health.isReady
                              ? l10n.databaseStatusReady
                              : l10n.databaseStatusError,
                          icon: health.isReady
                              ? Icons.check_circle_outline
                              : Icons.error_outline,
                          tone: health.isReady
                              ? StatusTone.success
                              : StatusTone.danger,
                        ),
                        const SizedBox(height: AppSpacing.s12),
                        Text(
                          'SQLite: ${ArabicNumbers.bidiIsolate(health.sqliteVersion)}',
                        ),
                        Text(
                          'Cipher: ${ArabicNumbers.bidiIsolate(health.cipherVersion)}',
                        ),
                        Text(
                          'Schema: v${health.schemaVersion} | Encrypted: ${health.isEncrypted}',
                        ),
                        Text(
                          'WAL: ${health.journalMode} | Sync: ${health.synchronousMode} | FK: ${health.foreignKeysEnabled}',
                        ),
                        if (health.errorDetail != null) ...[
                          const SizedBox(height: AppSpacing.s8),
                          Text(
                            health.errorDetail!,
                            style: TextStyle(color: theme.colorScheme.error),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.s16),
            SecondaryButton(
              label: l10n.databaseProofRunChecks,
              icon: Icons.refresh,
              expand: true,
              onPressed: () => ref.invalidate(databaseHealthProvider),
            ),
          ],
        ),
      ),
    );
  }
}
