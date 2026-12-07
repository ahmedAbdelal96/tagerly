import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../../services/security/security_contracts.dart';
import 'activation_providers.dart';

/// Minimum offline activation gate before protected database sessions run.
class ActivationScreen extends ConsumerStatefulWidget {
  const ActivationScreen({super.key, this.onActivated});

  final VoidCallback? onActivated;

  @override
  ConsumerState<ActivationScreen> createState() => _ActivationScreenState();
}

class _ActivationScreenState extends ConsumerState<ActivationScreen> {
  final _tokenController = TextEditingController();

  @override
  void dispose() {
    _tokenController.dispose();
    super.dispose();
  }

  String _mapReason(AppLocalizations l10n, ActivationStatus status) {
    return switch (status.reason) {
      'license_public_key_unconfigured' => l10n.activationPublicKeyMissing,
      'activation_storage_unavailable' => l10n.activationStorageUnavailable,
      _ => l10n.activationInvalidToken,
    };
  }

  Future<void> _submit() async {
    final token = _tokenController.text.trim();
    if (token.isEmpty) return;
    final result = await ref
        .read(activationControllerProvider.notifier)
        .submitToken(token);
    if (result.isActive && mounted) {
      widget.onActivated?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final requestAsync = ref.watch(activationRequestProvider);
    final statusAsync = ref.watch(activationStatusProvider);
    final submitState = ref.watch(activationControllerProvider);

    final isPending = submitState.isLoading;
    final latestStatus = submitState.value ?? statusAsync.value;
    final showError =
        latestStatus != null &&
        (latestStatus.state == ActivationState.invalid ||
            latestStatus.state == ActivationState.storageUnavailable);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.activationTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
          children: [
            Text(l10n.activationSubtitle, style: theme.textTheme.bodyLarge),
            const SizedBox(height: AppSpacing.s16),
            requestAsync.when(
              loading: () => LoadingState(label: l10n.loadingStateLabel),
              error: (_, _) => ErrorBanner(
                title: l10n.activationTitle,
                body: l10n.activationStorageUnavailable,
                retryLabel: l10n.retryAction,
                onRetry: () => ref.invalidate(activationRequestProvider),
              ),
              data: (req) => Card(
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.activationDeviceCodeLabel,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.s8),
                      SelectableText(
                        ArabicNumbers.bidiIsolate(req.installationId),
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.s12),
                      SecondaryButton(
                        label: l10n.activationCopyCode,
                        icon: Icons.copy_outlined,
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(text: req.installationId),
                          );
                          AppFeedback.show(context, l10n.activationCodeCopied);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            if (showError) ...[
              ErrorBanner(
                title: l10n.activationTitle,
                body: _mapReason(l10n, latestStatus),
              ),
              const SizedBox(height: AppSpacing.s16),
            ],
            AppTextField(
              controller: _tokenController,
              label: l10n.activationTokenLabel,
              hint: l10n.activationTokenHint,
              textDirection: TextDirection.ltr,
              enabled: !isPending,
            ),
            const SizedBox(height: AppSpacing.s16),
            PrimaryButton(
              label: l10n.activationSubmit,
              pendingLabel: l10n.activationPending,
              isPending: isPending,
              icon: Icons.verified_user_outlined,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
