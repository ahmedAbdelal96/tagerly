import 'package:flutter/material.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../l10n/app_localizations.dart';
import '../tokens/app_spacing.dart';

/// Standard directional text input with consistent M3 styling.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    required this.label,
    this.hint,
    this.errorText,
    this.enabled = true,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.textDirection,
  });

  final TextEditingController? controller;
  final String label;
  final String? hint;
  final String? errorText;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextDirection? textDirection;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textDirection: textDirection,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}

/// Direct monetary input that normalizes Arabic-Indic digits into [Money].
///
/// Blank input emits `null` (blank is never treated as zero).
class MoneyInput extends StatefulWidget {
  const MoneyInput({
    super.key,
    required this.label,
    this.initialValue,
    this.onChanged,
    this.errorText,
    this.enabled = true,
    this.currencyLabel,
    this.compact = false,
    this.fillColor,
    this.showLabel = true,
  });

  final String label;
  final Money? initialValue;
  final ValueChanged<Money?>? onChanged;
  final String? errorText;
  final bool enabled;
  final String? currencyLabel;
  final bool compact;
  final Color? fillColor;
  final bool showLabel;

  @override
  State<MoneyInput> createState() => _MoneyInputState();
}

class _MoneyInputState extends State<MoneyInput> {
  late final TextEditingController _controller;
  String? _localError;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.initialValue == null
          ? ''
          : ArabicNumbers.formatMoney(widget.initialValue!),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant MoneyInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldMinor = oldWidget.initialValue?.minorUnits;
    final newMinor = widget.initialValue?.minorUnits;
    if (oldMinor != newMinor && _parseCurrentValue()?.minorUnits != newMinor) {
      _controller.text = widget.initialValue == null
          ? ''
          : ArabicNumbers.formatMoney(widget.initialValue!);
      _localError = null;
    }
  }

  Money? _parseCurrentValue() => ArabicNumbers.tryParseMoney(_controller.text);

  void _handleChanged(String raw) {
    final l10n = AppLocalizations.of(context);
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      setState(() => _localError = null);
      widget.onChanged?.call(null);
      return;
    }

    final parsed = ArabicNumbers.tryParseMoney(trimmed);
    if (parsed == null) {
      final normalized = ArabicNumbers.normalizeDigits(trimmed);
      setState(() {
        _localError = normalized.startsWith('-')
            ? l10n.errorNegativeNotAllowed
            : l10n.errorInvalidNumber;
      });
      widget.onChanged?.call(null);
      return;
    }

    setState(() => _localError = null);
    widget.onChanged?.call(parsed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final field = TextField(
      controller: _controller,
      enabled: widget.enabled,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.start,
      onChanged: _handleChanged,
      decoration: InputDecoration(
        constraints: widget.compact
            ? const BoxConstraints(minHeight: AppSpacing.minTouchTarget)
            : null,
        contentPadding: widget.compact
            ? const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.s8,
                vertical: AppSpacing.s8,
              )
            : null,
        filled: true,
        fillColor:
            widget.fillColor ??
            Theme.of(context).colorScheme.surfaceContainerHighest,
        labelText: widget.showLabel ? widget.label : null,
        hintText: widget.showLabel ? null : widget.label,
        border: _compactBorder(context),
        enabledBorder: _compactBorder(context),
        focusedBorder: _compactBorder(context, focused: true),
        errorText: widget.errorText ?? _localError,
        suffixText: widget.currencyLabel ?? l10n.currencyEgp,
      ),
    );
    return widget.showLabel
        ? field
        : Semantics(label: widget.label, textField: true, child: field);
  }
}

/// Direct quantity input with optional +/- steppers and 48dp touch targets.
///
/// Blank input emits `null` (blank is never treated as zero).
class QuantityInput extends StatefulWidget {
  const QuantityInput({
    super.key,
    required this.label,
    this.initialValue,
    this.onChanged,
    this.errorText,
    this.enabled = true,
    this.showSteppers = true,
    this.compact = false,
    this.fillColor,
    this.showLabel = true,
  });

  final String label;
  final Quantity? initialValue;
  final ValueChanged<Quantity?>? onChanged;
  final String? errorText;
  final bool enabled;
  final bool showSteppers;
  final bool compact;
  final Color? fillColor;
  final bool showLabel;

  @override
  State<QuantityInput> createState() => _QuantityInputState();
}

class _QuantityInputState extends State<QuantityInput> {
  late final TextEditingController _controller;
  Quantity? _current;
  String? _localError;

  @override
  void initState() {
    super.initState();
    _current = widget.initialValue;
    _controller = TextEditingController(
      text: _current == null ? '' : ArabicNumbers.formatQuantity(_current!),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant QuantityInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldValue = oldWidget.initialValue?.milliUnits;
    final newValue = widget.initialValue?.milliUnits;
    if (oldValue != newValue && _current?.milliUnits != newValue) {
      _current = widget.initialValue;
      _controller.text = _current == null
          ? ''
          : ArabicNumbers.formatQuantity(_current!);
      _localError = null;
    }
  }

  void _handleTextChanged(String raw) {
    final l10n = AppLocalizations.of(context);
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _current = null;
        _localError = null;
      });
      widget.onChanged?.call(null);
      return;
    }
    final parsed = ArabicNumbers.tryParseQuantity(trimmed);
    if (parsed == null) {
      final normalized = ArabicNumbers.normalizeDigits(trimmed);
      setState(() {
        _current = null;
        _localError = normalized.startsWith('-')
            ? l10n.errorNegativeNotAllowed
            : l10n.errorInvalidNumber;
      });
      widget.onChanged?.call(null);
      return;
    }
    setState(() {
      _current = parsed;
      _localError = null;
    });
    widget.onChanged?.call(parsed);
  }

  void _step(int deltaWhole) {
    final base = _current ?? Quantity.zero;
    final nextMilli = base.milliUnits + (deltaWhole * Quantity.scale);
    if (nextMilli < 0 || nextMilli > Quantity.maxMilliUnits) return;
    final next = Quantity(nextMilli);
    setState(() {
      _current = next;
      _localError = null;
      _controller.text = ArabicNumbers.formatQuantity(next);
    });
    widget.onChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final field = TextField(
      controller: _controller,
      enabled: widget.enabled,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
      onChanged: _handleTextChanged,
      decoration: InputDecoration(
        constraints: widget.compact
            ? const BoxConstraints(minHeight: AppSpacing.minTouchTarget)
            : null,
        contentPadding: widget.compact
            ? const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.s8,
                vertical: AppSpacing.s8,
              )
            : null,
        filled: true,
        fillColor:
            widget.fillColor ??
            Theme.of(context).colorScheme.surfaceContainerHighest,
        labelText: widget.showLabel ? widget.label : null,
        hintText: widget.showLabel ? null : widget.label,
        border: _compactBorder(context),
        enabledBorder: _compactBorder(context),
        focusedBorder: _compactBorder(context, focused: true),
        errorText: widget.errorText ?? _localError,
      ),
    );
    final accessibleField = widget.showLabel
        ? field
        : Semantics(label: widget.label, textField: true, child: field);
    if (!widget.showSteppers) return accessibleField;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton.outlined(
          tooltip: l10n.decreaseQuantityTooltip,
          onPressed: widget.enabled ? () => _step(-1) : null,
          constraints: const BoxConstraints(
            minWidth: AppSpacing.minTouchTarget,
            minHeight: AppSpacing.minTouchTarget,
          ),
          icon: const Icon(Icons.remove),
        ),
        const SizedBox(width: AppSpacing.s8),
        Expanded(child: accessibleField),
        const SizedBox(width: AppSpacing.s8),
        IconButton.outlined(
          tooltip: l10n.increaseQuantityTooltip,
          onPressed: widget.enabled ? () => _step(1) : null,
          constraints: const BoxConstraints(
            minWidth: AppSpacing.minTouchTarget,
            minHeight: AppSpacing.minTouchTarget,
          ),
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

InputBorder _compactBorder(BuildContext context, {bool focused = false}) {
  final colors = Theme.of(context).colorScheme;
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
    borderSide: BorderSide(
      color: focused ? colors.primary : colors.outlineVariant,
      width: focused ? 1.5 : 1,
    ),
  );
}

/// Search field with clear button and minimum 48dp touch targets.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    required this.label,
    this.hint,
    this.onChanged,
    this.initialQuery = '',
  });

  final String label;
  final String? hint;
  final ValueChanged<String>? onChanged;
  final String initialQuery;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _controller,
      builder: (context, value, _) {
        return TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hint ?? l10n.hintSearchInput,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.clearSearchTooltip,
                    onPressed: () {
                      _controller.clear();
                      widget.onChanged?.call('');
                    },
                    icon: const Icon(Icons.close),
                  ),
          ),
        );
      },
    );
  }
}
