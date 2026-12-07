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

    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.purchasePaymentSection,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            Container(
              padding: const EdgeInsets.all(AppSpacing.s4),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
              ),
              child: Row(
                children: options.map((opt) {
                  final (mode, label, icon) = opt;
                  final isSelected = selected == mode;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 2,
                      ),
                      child: Material(
                        color: isSelected ? colors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSmall,
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSmall,
                          ),
                          onTap: enabled ? () => onChanged(mode) : null,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              minHeight: AppSpacing.minTouchTarget,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  icon,
                                  size: 18,
                                  color: isSelected
                                      ? colors.onPrimary
                                      : colors.onSurfaceVariant,
                                ),
                                const SizedBox(width: AppSpacing.s4),
                                Flexible(
                                  child: Text(
                                    label,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: isSelected
                                              ? colors.onPrimary
                                              : colors.onSurfaceVariant,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
