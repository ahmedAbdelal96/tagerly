import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../tokens/app_spacing.dart';

/// Payment mode options for purchase/sale settlement.
enum PaymentMode { cashFull, creditFull, partial }

/// Accessible payment mode selector (كاش / آجل / دفع جزء).
///
/// Uses [Wrap] with >= 48dp touch targets so 320dp and 200% text scale never
/// overflow horizontally.
class PaymentModeControl extends StatelessWidget {
  const PaymentModeControl({
    super.key,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  final PaymentMode selected;
  final ValueChanged<PaymentMode> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = <(PaymentMode, String, IconData)>[
      (PaymentMode.cashFull, l10n.paymentCashFull, Icons.payments_outlined),
      (PaymentMode.creditFull, l10n.paymentCreditFull, Icons.schedule_outlined),
      (PaymentMode.partial, l10n.paymentPartial, Icons.pie_chart_outline),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.purchasePaymentSection,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.s8),
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: options.map((opt) {
            final (mode, label, icon) = opt;
            final isSelected = selected == mode;
            return ChoiceChip(
              avatar: Icon(icon, size: 18),
              label: Text(label),
              selected: isSelected,
              materialTapTargetSize: MaterialTapTargetSize.padded,
              onSelected: enabled ? (_) => onChanged(mode) : null,
            );
          }).toList(),
        ),
      ],
    );
  }
}
