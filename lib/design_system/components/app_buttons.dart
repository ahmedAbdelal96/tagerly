import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';

/// Primary screen action button (minimum 52dp height).
///
/// Blocks repeated taps while [isPending] is true and shows a compact spinner.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.pendingLabel,
    this.isPending = false,
    this.icon,
    this.expand = true,
  });

  final String label;
  final String? pendingLabel;
  final VoidCallback? onPressed;
  final bool isPending;
  final IconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isPending ? null : onPressed;
    final displayText = isPending ? (pendingLabel ?? label) : label;

    final buttonChild = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isPending) ...[
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2.2),
          ),
          const SizedBox(width: AppSpacing.s8),
        ] else if (icon != null) ...[
          Icon(icon, size: 20),
          const SizedBox(width: AppSpacing.s8),
        ],
        Flexible(
          child: Text(
            displayText,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    final button = FilledButton(
      onPressed: effectiveOnPressed,
      child: buttonChild,
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Secondary outline button (minimum 48dp height).
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final button = OutlinedButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20),
            const SizedBox(width: AppSpacing.s8),
          ],
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// High-emphasis destructive/reversal action (red outline + icon + text).
class DestructiveAction extends StatelessWidget {
  const DestructiveAction({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.warning_amber_rounded,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.error,
        side: BorderSide(
          color: onPressed == null
              ? colorScheme.outlineVariant
              : colorScheme.error,
        ),
        minimumSize: const Size(
          AppSpacing.minTouchTarget,
          AppSpacing.minTouchTarget,
        ),
      ),
      icon: Icon(icon, size: 20),
      label: Text(label),
    );
  }
}
