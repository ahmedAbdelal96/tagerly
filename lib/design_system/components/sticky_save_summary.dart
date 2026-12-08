import 'package:flutter/material.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../l10n/app_localizations.dart';
import '../tokens/app_spacing.dart';
import 'app_buttons.dart';

/// Sticky editor bottom summary showing net/paid/remaining and primary save CTA.
class StickySaveSummary extends StatelessWidget {
  const StickySaveSummary({
    super.key,
    required this.netTotal,
    required this.paidAmount,
    required this.remainingAmount,
    required this.saveLabel,
    required this.pendingLabel,
    required this.isPending,
    required this.onSave,
    this.netLabel,
    this.paidLabel,
    this.remainingLabel,
    this.saveIcon,
  });

  final Money netTotal;
  final Money paidAmount;
  final Money remainingAmount;
  final String saveLabel;
  final String pendingLabel;
  final bool isPending;
  final VoidCallback? onSave;
  final String? netLabel;
  final String? paidLabel;
  final String? remainingLabel;
  final IconData? saveIcon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: _SummaryMetric(
                label: netLabel ?? l10n.purchaseNetLabel,
                value: netTotal,
                prominent: true,
              ),
            ),
            Expanded(
              child: _SummaryMetric(
                label: paidLabel ?? l10n.purchasePaidAmountLabel,
                value: paidAmount,
              ),
            ),
            Expanded(
              child: _SummaryMetric(
                label: remainingLabel ?? l10n.purchaseRemainingLabel,
                value: remainingAmount,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s8),
        PrimaryButton(
          key: const ValueKey('sticky-save-button'),
          label: saveLabel,
          pendingLabel: pendingLabel,
          isPending: isPending,
          icon: saveIcon ?? Icons.check_circle_outline,
          onPressed: onSave,
        ),
      ],
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    this.prominent = false,
  });

  final String label;
  final Money value;
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      key: ValueKey('summary-metric-$label'),
      padding: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.s4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            maxLines: 2,
            softWrap: true,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall,
          ),
          const SizedBox(height: AppSpacing.s4),
          Text(
            ArabicNumbers.formatMoney(
              value,
              currencyLabel: AppLocalizations.of(context).currencyEgp,
            ),
            maxLines: 2,
            softWrap: true,
            textAlign: TextAlign.center,
            style:
                (prominent
                        ? theme.textTheme.titleMedium
                        : theme.textTheme.labelLarge)
                    ?.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
          ),
        ],
      ),
    );
  }
}
