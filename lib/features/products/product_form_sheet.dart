import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import 'products_providers.dart';

/// Opens a compact modal bottom sheet to create a new product and return its
/// [ProductPriceSnapshot] without leaving the caller's draft.
Future<ProductPriceSnapshot?> showCreateProductSheet(
  BuildContext context,
  WidgetRef ref,
) {
  return showModalBottomSheet<ProductPriceSnapshot>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _CreateProductSheet(),
  );
}

Future<ProductPriceSnapshot?> showEditProductSheet(
  BuildContext context,
  WidgetRef ref,
  ProductPriceSnapshot product,
) {
  return showModalBottomSheet<ProductPriceSnapshot>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _CreateProductSheet(product: product),
  );
}

class _CreateProductSheet extends ConsumerStatefulWidget {
  const _CreateProductSheet({this.product});

  final ProductPriceSnapshot? product;

  @override
  ConsumerState<_CreateProductSheet> createState() =>
      _CreateProductSheetState();
}

class _CreateProductSheetState extends ConsumerState<_CreateProductSheet> {
  final _nameController = TextEditingController();
  final _codeController = TextEditingController();
  final _unitController = TextEditingController(text: 'قطعة');
  Money? _purchasePrice;
  String? _nameError;
  String? _codeError;
  String? _unitError;
  String? _submitError;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    if (product == null) {
      final suffix = DateTime.now().millisecondsSinceEpoch % 100000;
      _codeController.text = 'P-$suffix';
    } else {
      _codeController.text = product.code;
      _nameController.text = product.name;
      _unitController.text = product.baseUnitCode;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context);
    final name = _nameController.text.trim();
    final code = _codeController.text.trim();
    final unit = _unitController.text.trim();

    setState(() {
      _nameError = name.isEmpty ? l10n.productRequiredName : null;
      _codeError = code.isEmpty ? l10n.productRequiredCode : null;
      _unitError = unit.isEmpty ? l10n.productRequiredUnit : null;
      _submitError = null;
    });
    if (_nameError != null || _codeError != null || _unitError != null) {
      return;
    }

    setState(() => _isSaving = true);
    try {
      final notifier = ref.read(productsListProvider.notifier);
      final created = widget.product == null
          ? await notifier.createProduct(
              code: code,
              name: name,
              baseUnitCode: unit,
              defaultPurchasePrice: _purchasePrice,
            )
          : await notifier.updateProduct(
              product: widget.product!,
              code: code,
              name: name,
              defaultPurchasePrice: _purchasePrice,
            );
      if (mounted) {
        Navigator.of(context).pop(created);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _submitError = AppFailureLocalizer.message(l10n, e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpacing.gutter,
        AppSpacing.s16,
        AppSpacing.gutter,
        AppSpacing.gutter + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.product == null
                  ? l10n.productCreateTitle
                  : l10n.productEditTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s16),
            if (_submitError != null) ...[
              ErrorBanner(title: l10n.errorBannerTitle, body: _submitError!),
              const SizedBox(height: AppSpacing.s12),
            ],
            AppTextField(
              key: const ValueKey('product-name-input'),
              controller: _nameController,
              label: l10n.productNameLabel,
              hint: l10n.productNameHint,
              errorText: _nameError,
              enabled: !_isSaving,
            ),
            const SizedBox(height: AppSpacing.s12),
            AppTextField(
              key: const ValueKey('product-code-input'),
              controller: _codeController,
              label: l10n.productCodeLabel,
              hint: l10n.productCodeHint,
              errorText: _codeError,
              enabled: !_isSaving,
              textDirection: TextDirection.ltr,
            ),
            const SizedBox(height: AppSpacing.s12),
            AppTextField(
              key: const ValueKey('product-unit-input'),
              controller: _unitController,
              label: l10n.productUnitLabel,
              hint: l10n.productUnitHint,
              errorText: _unitError,
              enabled: !_isSaving,
            ),
            const SizedBox(height: AppSpacing.s12),
            MoneyInput(
              key: const ValueKey('product-purchase-price-input'),
              label: l10n.productPurchasePriceLabel,
              initialValue: widget.product?.purchasePriceMinor == null
                  ? null
                  : Money(widget.product!.purchasePriceMinor!),
              enabled: !_isSaving,
              onChanged: (value) => _purchasePrice = value,
            ),
            const SizedBox(height: AppSpacing.s16),
            PrimaryButton(
              label: l10n.productSaveAction,
              pendingLabel: l10n.actionPrimaryPending,
              isPending: _isSaving,
              icon: Icons.save_outlined,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
