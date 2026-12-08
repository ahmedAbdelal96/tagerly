import 'package:flutter/material.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../theme/tagerly_theme.dart';
import '../tokens/app_spacing.dart';
import 'app_buttons.dart';

/// Semantic status tone; always paired with text and an icon.
enum StatusTone { neutral, success, warning, danger, info }

/// Status badge that always renders both an icon and text (never color alone).
class StatusLabel extends StatelessWidget {
  const StatusLabel({
    super.key,
    required this.label,
    required this.icon,
    this.tone = StatusTone.neutral,
  });

  final String label;
  final IconData icon;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.semanticColors;
    final scheme = theme.colorScheme;

    final (Color bg, Color fg) = switch (tone) {
      StatusTone.neutral => (scheme.surfaceContainer, colors.textMutedOnTint),
      StatusTone.success => (colors.successContainer, colors.success),
      StatusTone.warning => (colors.warningContainer, colors.warning),
      StatusTone.danger => (colors.dangerContainer, colors.danger),
      StatusTone.info => (scheme.primaryContainer, scheme.onPrimaryContainer),
    };

    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s4,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: AppSpacing.s4),
            Flexible(
              child: Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Neutral financial figure card with explicit Arabic label and currency.
class MoneyCard extends StatelessWidget {
  const MoneyCard({
    super.key,
    required this.label,
    required this.amount,
    required this.currencyLabel,
    this.supportingText,
    this.status,
  });

  final String label;
  final Money amount;
  final String currencyLabel;
  final String? supportingText;
  final StatusLabel? status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final formatted = ArabicNumbers.formatMoney(
      amount,
      currencyLabel: currencyLabel,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
                if (status != null) ...[
                  const SizedBox(width: AppSpacing.s8),
                  status!,
                ],
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(formatted, style: theme.textTheme.displaySmall),
            if (supportingText != null) ...[
              const SizedBox(height: AppSpacing.s4),
              Text(supportingText!, style: theme.textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}

/// Home quick-action tile with icon + short Arabic verb and >= 48dp target.
class QuickActionTile extends StatelessWidget {
  const QuickActionTile({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.vertical = false,
    this.emphasized = false,
    this.subtitle,
    this.accent,
    this.accentContainer,
    this.accentOnContainer,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final bool vertical;
  final bool emphasized;
  final String? subtitle;
  final Color? accent;
  final Color? accentContainer;
  final Color? accentOnContainer;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final actionColor = accent ?? scheme.primary;
    final actionContainer = accentContainer ?? scheme.primaryContainer;
    final actionOnContainer = accentOnContainer ?? scheme.onPrimaryContainer;
    final card = Card(
      color: emphasized ? actionColor : actionContainer,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: compact ? 64 : (vertical ? 130 : 72),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.all(
              compact ? AppSpacing.s8 : AppSpacing.s12,
            ),
            child: compact
                ? Row(
                    children: [
                      _QuickActionIcon(
                        icon: icon,
                        emphasized: emphasized,
                        accent: actionColor,
                      ),
                      const SizedBox(width: AppSpacing.s8),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              label,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: emphasized
                                    ? scheme.onPrimary
                                    : actionOnContainer,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (subtitle != null)
                              Text(
                                subtitle!,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: emphasized
                                      ? scheme.onPrimary.withValues(alpha: 0.88)
                                      : actionOnContainer.withValues(
                                          alpha: 0.8,
                                        ),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ],
                  )
                : vertical
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _QuickActionIcon(
                        icon: icon,
                        emphasized: emphasized,
                        accent: actionColor,
                      ),
                      const SizedBox(height: AppSpacing.s8),
                      Text(
                        label,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: emphasized
                              ? scheme.onPrimary
                              : actionOnContainer,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: emphasized
                                ? scheme.onPrimary.withValues(alpha: 0.88)
                                : actionOnContainer.withValues(alpha: 0.8),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  )
                : Row(
                    children: [
                      _QuickActionIcon(
                        icon: icon,
                        emphasized: emphasized,
                        accent: actionColor,
                      ),
                      const SizedBox(width: AppSpacing.s12),
                      Expanded(
                        child: Text(
                          label,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: actionOnContainer,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
    return card;
  }
}

class _QuickActionIcon extends StatelessWidget {
  const _QuickActionIcon({
    required this.icon,
    required this.emphasized,
    required this.accent,
  });

  final IconData icon;
  final bool emphasized;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: emphasized
            ? scheme.onPrimary.withValues(alpha: 0.16)
            : scheme.surface.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
      ),
      child: Icon(
        icon,
        size: 24,
        color: emphasized ? scheme.onPrimary : accent,
      ),
    );
  }
}

/// Empty state card with one explanation and optional action.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.body,
    this.icon = Icons.inbox_outlined,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final String title;
  final String body;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: compact ? 24 : 36,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        SizedBox(height: compact ? AppSpacing.s4 : AppSpacing.s12),
        Text(
          title,
          style: compact
              ? theme.textTheme.titleMedium
              : theme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.s4),
        Text(
          body,
          style: compact
              ? theme.textTheme.bodySmall
              : theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        if (actionLabel != null && onAction != null) ...[
          SizedBox(height: compact ? AppSpacing.s8 : AppSpacing.s16),
          compact
              ? TextButton(onPressed: onAction, child: Text(actionLabel!))
              : SecondaryButton(label: actionLabel!, onPressed: onAction),
        ],
      ],
    );
    if (compact) {
      return Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          vertical: AppSpacing.s12,
        ),
        child: content,
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s20),
        child: content,
      ),
    );
  }
}

/// Minimal non-blocking loading indicator.
class LoadingState extends StatelessWidget {
  const LoadingState({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2.2),
          ),
          const SizedBox(width: AppSpacing.s12),
          Flexible(child: Text(label, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

/// Inline error banner preserving entered form data.
class ErrorBanner extends StatelessWidget {
  const ErrorBanner({
    super.key,
    required this.title,
    required this.body,
    this.retryLabel,
    this.onRetry,
  });

  final String title;
  final String body;
  final String? retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.semanticColors;
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
        decoration: BoxDecoration(
          color: colors.dangerContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
          border: Border.all(color: colors.danger),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.error_outline, color: colors.danger, size: 20),
                const SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.danger,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textPrimary,
              ),
            ),
            if (retryLabel != null && onRetry != null) ...[
              const SizedBox(height: AppSpacing.s8),
              SecondaryButton(label: retryLabel!, onPressed: onRetry),
            ],
          ],
        ),
      ),
    );
  }
}

/// Full-section error state with retry callback.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.title,
    required this.body,
    required this.retryLabel,
    required this.onRetry,
  });

  final String title;
  final String body;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
      child: ErrorBanner(
        title: title,
        body: body,
        retryLabel: retryLabel,
        onRetry: onRetry,
      ),
    );
  }
}

/// Non-blocking durable feedback snackbar helper.
abstract final class AppFeedback {
  static void show(BuildContext context, String message) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

/// Confirmation dialog reserved for reversal, restore, or destructive actions.
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.cancelLabel,
  });

  final String title;
  final String body;
  final String confirmLabel;
  final String cancelLabel;

  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String body,
    required String confirmLabel,
    required String cancelLabel,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => ConfirmDialog(
        title: title,
        body: body,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.semanticColors;
    return AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: colors.danger),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}
