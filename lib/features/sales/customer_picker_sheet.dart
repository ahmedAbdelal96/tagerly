import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../design_system/components/picker_sheet.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import '../accounts/party_form_sheet.dart';

Future<PartySummary?> showCustomerPickerSheet(
  BuildContext context,
  WidgetRef ref,
) {
  return showModalBottomSheet<PartySummary>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const _CustomerPickerSheet(),
  );
}

class _CustomerPickerSheet extends ConsumerStatefulWidget {
  const _CustomerPickerSheet();

  @override
  ConsumerState<_CustomerPickerSheet> createState() =>
      _CustomerPickerSheetState();
}

class _CustomerPickerSheetState extends ConsumerState<_CustomerPickerSheet> {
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
      final customers = page.items
          .where((party) => party.kind == 'customer' || party.kind == 'both')
          .toList(growable: false);
      setState(() {
        _items = reset ? customers : [..._items, ...customers];
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (error) {
      if (!mounted || token != _requestToken) return;
      setState(() {
        _isLoading = false;
        _isLoadingMore = false;
        _error = error;
      });
    }
  }

  Future<void> _quickAddCustomer() async {
    final created = await showPartyFormSheet(context, ref, kind: 'customer');
    if (created != null && mounted) Navigator.of(context).pop(created);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PagedPickerSheet<PartySummary>(
      title: l10n.saleSelectCustomer,
      searchLabel: l10n.labelSearchInput,
      searchHint: l10n.customerSearchHint,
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
      emptyTitle: l10n.customersEmptyTitle,
      emptyBody: l10n.customersEmptyBody,
      quickAddLabel: l10n.accountsAddCustomer,
      onQuickAdd: _quickAddCustomer,
      onSearchChanged: (query) {
        _query = query.trim();
        _load(reset: true);
      },
      itemBuilder: (context, customer, index) => Card(
        child: ListTile(
          key: ValueKey('sale-customer-${customer.id}'),
          leading: const Icon(Icons.person_outline),
          title: Text(customer.name),
          subtitle: customer.phone == null ? null : Text(customer.phone!),
          onTap: () => Navigator.of(context).pop(customer),
        ),
      ),
    );
  }
}
