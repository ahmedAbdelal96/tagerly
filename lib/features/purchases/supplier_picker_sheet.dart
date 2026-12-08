import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/picker_sheet.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

/// Opens a bounded supplier picker with inline supplier creation.
Future<PartySummary?> showSupplierPickerSheet(
  BuildContext context,
  WidgetRef ref,
) {
  return showModalBottomSheet<PartySummary>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _SupplierPickerSheet(),
  );
}

class _SupplierPickerSheet extends ConsumerStatefulWidget {
  const _SupplierPickerSheet();

  @override
  ConsumerState<_SupplierPickerSheet> createState() =>
      _SupplierPickerSheetState();
}

class _SupplierPickerSheetState extends ConsumerState<_SupplierPickerSheet> {
  List<PartySummary> _items = const [];
  PartySearchCursor? _cursor;
  bool _hasMore = false;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  Object? _error;
  String _query = '';
  int _requestToken = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(reset: true));
  }

  Future<void> _load({required bool reset}) async {
    final token = ++_requestToken;
    setState(() {
      if (reset) {
        _isLoading = true;
        _cursor = null;
      } else {
        _isLoadingMore = true;
      }
      _error = null;
    });

    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final page = await session.read(
        (db) => BackendReadRepository(db).searchPartiesPage(
          query: _query,
          cursor: reset ? null : _cursor,
          limit: 20,
        ),
      );
      if (!mounted || token != _requestToken) return;
      final suppliers = page.items
          .where((p) => p.kind == 'supplier' || p.kind == 'both')
          .toList(growable: false);
      setState(() {
        _items = reset ? suppliers : [..._items, ...suppliers];
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (e) {
      if (!mounted || token != _requestToken) return;
      setState(() {
        _isLoading = false;
        _isLoadingMore = false;
        _error = e;
      });
    }
  }

  Future<void> _quickAddSupplier() async {
    final created = await showModalBottomSheet<PartySummary>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const _QuickAddSupplierSheet(),
    );
    if (created != null && mounted) {
      Navigator.of(context).pop(created);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PagedPickerSheet<PartySummary>(
      title: l10n.purchaseSelectSupplier,
      searchLabel: l10n.labelSearchInput,
      searchHint: l10n.supplierSearchHint,
      items: _items,
      itemKey: (item) => ValueKey(item.id),
      isLoading: _isLoading,
      isLoadingMore: _isLoadingMore,
      hasMore: _hasMore,
      onLoadMore: () => _load(reset: false),
      errorTitle: _error == null ? null : l10n.errorBannerTitle,
      errorBody: _error == null
          ? null
          : AppFailureLocalizer.message(l10n, _error!),
      onRetry: () => _load(reset: true),
      emptyTitle: l10n.suppliersEmptyTitle,
      emptyBody: l10n.suppliersEmptyBody,
      quickAddLabel: l10n.purchaseQuickAddSupplier,
      onQuickAdd: _quickAddSupplier,
      onSearchChanged: (q) {
        _query = q.trim();
        _load(reset: true);
      },
      itemBuilder: (context, supplier, index) => Card(
        child: ListTile(
          title: Text(supplier.name),
          subtitle: supplier.phone == null
              ? null
              : Text(ArabicNumbers.bidiIsolate(supplier.phone!)),
          onTap: () => Navigator.of(context).pop(supplier),
        ),
      ),
    );
  }
}

class _QuickAddSupplierSheet extends ConsumerStatefulWidget {
  const _QuickAddSupplierSheet();

  @override
  ConsumerState<_QuickAddSupplierSheet> createState() =>
      _QuickAddSupplierSheetState();
}

class _QuickAddSupplierSheetState
    extends ConsumerState<_QuickAddSupplierSheet> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _nameError;
  String? _submitError;
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context);
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = l10n.productRequiredName);
      return;
    }

    setState(() {
      _nameError = null;
      _submitError = null;
      _isSaving = true;
    });

    try {
      final nowEpoch = DateTime.now().millisecondsSinceEpoch;
      final code = 'SUP-${nowEpoch % 100000}';
      final phone = _phoneController.text.trim();
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final id = await session.write(
        (db) => BackendReadRepository(db).createParty(
          code: code,
          name: name,
          kind: 'supplier',
          phone: phone.isEmpty ? null : phone,
          nowEpoch: nowEpoch,
        ),
        operationCode: 'supplier.create',
      );
      if (mounted) {
        Navigator.of(context).pop(
          PartySummary(
            id: id,
            code: code,
            name: name,
            kind: 'supplier',
            phone: phone.isEmpty ? null : phone,
            active: true,
          ),
        );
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.purchaseQuickAddSupplier,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.s12),
          if (_submitError != null) ...[
            ErrorBanner(title: l10n.errorBannerTitle, body: _submitError!),
            const SizedBox(height: AppSpacing.s12),
          ],
          AppTextField(
            controller: _nameController,
            label: l10n.supplierNameLabel,
            errorText: _nameError,
            enabled: !_isSaving,
          ),
          const SizedBox(height: AppSpacing.s12),
          AppTextField(
            controller: _phoneController,
            label: l10n.supplierPhoneLabel,
            keyboardType: TextInputType.phone,
            textDirection: TextDirection.ltr,
            enabled: !_isSaving,
          ),
          const SizedBox(height: AppSpacing.s16),
          PrimaryButton(
            label: l10n.supplierSaveAction,
            pendingLabel: l10n.actionPrimaryPending,
            isPending: _isSaving,
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}
