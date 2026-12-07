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
  });

  final DiscountMode mode;
  final Money? fixedAmount;
  final int? percentBasisPoints;
  final ValueChanged<DiscountMode> onModeChanged;
  final ValueChanged<Money?> onFixedChanged;
  final ValueChanged<int?> onPercentChanged;
  final bool enabled;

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
      (DiscountMode.none, l10n.purchaseDiscountNone),
      (DiscountMode.fixed, l10n.purchaseDiscountFixed),
      (DiscountMode.percent, l10n.purchaseDiscountPercent),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.purchaseDiscountSection,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.s8),
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: modes.map((entry) {
            final (mode, label) = entry;
            return ChoiceChip(
              label: Text(label),
              selected: widget.mode == mode,
              materialTapTargetSize: MaterialTapTargetSize.padded,
              onSelected: widget.enabled
                  ? (_) => widget.onModeChanged(mode)
                  : null,
            );
          }).toList(),
        ),
        if (widget.mode == DiscountMode.fixed) ...[
          const SizedBox(height: AppSpacing.s12),
          MoneyInput(
            label: l10n.purchaseDiscountValueLabel,
            initialValue: widget.fixedAmount,
            enabled: widget.enabled,
            onChanged: widget.onFixedChanged,
          ),
        ] else if (widget.mode == DiscountMode.percent) ...[
          const SizedBox(height: AppSpacing.s12),
          AppTextField(
            controller: _percentController,
            label: l10n.purchaseDiscountValueLabel,
            hint: '0 - 100',
            errorText: _percentError,
            enabled: widget.enabled,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textDirection: TextDirection.ltr,
            onChanged: _onPercentText,
            suffixIcon: const Padding(
              padding: EdgeInsetsDirectional.only(top: 14, end: 12),
              child: Text('%'),
            ),
          ),
        ],
      ],
    );
  }
}
