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
  });

  final Money netTotal;
  final Money paidAmount;
  final Money remainingAmount;
  final String saveLabel;
  final String pendingLabel;
  final bool isPending;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final currency = l10n.currencyEgp;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${l10n.purchaseNetLabel} (${l10n.purchasePaidAmountLabel}: ${ArabicNumbers.formatMoney(paidAmount, currencyLabel: currency)} • ${l10n.purchaseRemainingLabel}: ${ArabicNumbers.formatMoney(remainingAmount, currencyLabel: currency)})',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall,
              ),
            ),
            Text(
              ArabicNumbers.formatMoney(netTotal, currencyLabel: currency),
              style: theme.textTheme.titleLarge,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s12),
        PrimaryButton(
          key: const ValueKey('sticky-save-button'),
          label: saveLabel,
          pendingLabel: pendingLabel,
          isPending: isPending,
          icon: Icons.check_circle_outline,
          onPressed: onSave,
        ),
      ],
    );
  }
}
