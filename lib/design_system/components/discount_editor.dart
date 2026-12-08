import 'package:flutter/material.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../l10n/app_localizations.dart';
import '../tokens/app_spacing.dart';
import 'app_inputs.dart';

enum DiscountMode { none, fixed, percent }

/// Collapsible invoice discount selector (`none`, `fixed`, `percent`).
///
/// Emits raw entered values; authoritative discount allocation is computed by
/// the backend repository.
class DiscountEditor extends StatefulWidget {
  const DiscountEditor({
    super.key,
    required this.mode,
    required this.fixedAmount,
    required this.percentBasisPoints,
    required this.onModeChanged,
    required this.onFixedChanged,
    required this.onPercentChanged,
    this.enabled = true,
    this.title,
    this.noneLabel,
    this.fixedLabel,
    this.percentLabel,
    this.valueLabel,
    this.embedded = false,
  });

  final DiscountMode mode;
  final Money? fixedAmount;
  final int? percentBasisPoints;
  final ValueChanged<DiscountMode> onModeChanged;
  final ValueChanged<Money?> onFixedChanged;
  final ValueChanged<int?> onPercentChanged;
  final bool enabled;
  final String? title;
  final String? noneLabel;
  final String? fixedLabel;
  final String? percentLabel;
  final String? valueLabel;
  final bool embedded;

  @override
  State<DiscountEditor> createState() => _DiscountEditorState();
}

class _DiscountEditorState extends State<DiscountEditor> {
  late final TextEditingController _percentController;
  String? _percentError;

  @override
  void initState() {
    super.initState();
    _percentController = TextEditingController(
      text: widget.percentBasisPoints == null
          ? ''
          : (widget.percentBasisPoints! / 100).toStringAsFixed(
              widget.percentBasisPoints! % 100 == 0 ? 0 : 2,
            ),
    );
  }

  @override
  void dispose() {
    _percentController.dispose();
    super.dispose();
  }

  void _onPercentText(String raw) {
    final l10n = AppLocalizations.of(context);
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      setState(() => _percentError = null);
      widget.onPercentChanged(null);
      return;
    }
    final parsed = ArabicNumbers.tryParseMoney(trimmed, maxMinorUnits: 10000);
    if (parsed == null || parsed.minorUnits > 10000) {
      setState(() => _percentError = l10n.errorPurchaseDiscountInvalid);
      widget.onPercentChanged(null);
      return;
    }
    setState(() => _percentError = null);
    widget.onPercentChanged(parsed.minorUnits);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final modes = <(DiscountMode, String)>[
      (DiscountMode.none, widget.noneLabel ?? l10n.purchaseDiscountNone),
      (DiscountMode.fixed, widget.fixedLabel ?? l10n.purchaseDiscountFixed),
      (
        DiscountMode.percent,
        widget.percentLabel ?? l10n.purchaseDiscountPercent,
      ),
    ];

    final content = Padding(
      padding: EdgeInsetsDirectional.all(
        widget.embedded ? AppSpacing.s4 : AppSpacing.s12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title ?? l10n.purchaseDiscountSection,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.s8),
          _DiscountModeSegment(
            modes: modes,
            selected: widget.mode,
            enabled: widget.enabled,
            onChanged: widget.onModeChanged,
          ),
          if (widget.mode == DiscountMode.fixed) ...[
            const SizedBox(height: AppSpacing.s12),
            MoneyInput(
              label: widget.valueLabel ?? l10n.purchaseDiscountValueLabel,
              initialValue: widget.fixedAmount,
              enabled: widget.enabled,
              onChanged: widget.onFixedChanged,
            ),
          ] else if (widget.mode == DiscountMode.percent) ...[
            const SizedBox(height: AppSpacing.s12),
            AppTextField(
              controller: _percentController,
              label: widget.valueLabel ?? l10n.purchaseDiscountValueLabel,
              hint: '0 - 100',
              errorText: _percentError,
              enabled: widget.enabled,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textDirection: TextDirection.ltr,
              onChanged: _onPercentText,
              suffixIcon: const Padding(
                padding: EdgeInsetsDirectional.only(top: 14, end: 12),
                child: Text('%'),
              ),
            ),
          ],
        ],
      ),
    );
    return widget.embedded ? content : Card(child: content);
  }
}

class _DiscountModeSegment extends StatelessWidget {
  const _DiscountModeSegment({
    required this.modes,
    required this.selected,
    required this.enabled,
    required this.onChanged,
  });

  final List<(DiscountMode, String)> modes;
  final DiscountMode selected;
  final bool enabled;
  final ValueChanged<DiscountMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
      child: Row(
        children: modes.map((entry) {
          final (mode, label) = entry;
          final isSelected = mode == selected;
          return Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 2),
              child: Material(
                color: isSelected ? colors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
                  onTap: enabled ? () => onChanged(mode) : null,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: AppSpacing.minTouchTarget,
                    ),
                    child: Center(
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: isSelected
                              ? colors.onPrimary
                              : colors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
