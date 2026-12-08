import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';

/// Compact, accessible single-choice control for small finite option sets.
class CompactSegmentedControl<T> extends StatelessWidget {
  const CompactSegmentedControl({
    super.key,
    required this.items,
    required this.selected,
    required this.label,
    required this.onChanged,
    this.enabled = true,
  });

  final List<T> items;
  final T selected;
  final String Function(T item) label;
  final ValueChanged<T> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
      ),
      child: Row(
        children: [
          for (final item in items)
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 2),
                child: Material(
                  color: item == selected ? colors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                  child: InkWell(
                    onTap: enabled ? () => onChanged(item) : null,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: AppSpacing.minTouchTarget,
                      ),
                      child: Center(
                        child: Text(
                          label(item),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: item == selected
                                    ? colors.onPrimary
                                    : colors.onSurfaceVariant,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
