import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../core/formatting/arabic_numbers.dart';
import '../../core/money/money.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/sales_read_contracts.dart';
import '../../data/repositories/sales_read_repository.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/theme/tagerly_theme.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

final operationSaleDetailProvider = FutureProvider.autoDispose
    .family<_SaleOperationDetails?, int>((ref, documentId) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read((db) async {
        final detail = await SalesReadRepository(db)
            .fetchSaleDetail(documentId);
        if (detail == null) return null;
        final names = <int, String>{};
        final backend = BackendReadRepository(db);
        for (final line in detail.lines) {
          final product = await backend.fetchProductPriceSnapshot(
            line.productId,
          );
          if (product != null) names[line.productId] = product.name;
        }
        return _SaleOperationDetails(detail: detail, productNames: names);
      });
    });

final class _SaleOperationDetails {
  const _SaleOperationDetails({
    required this.detail,
    required this.productNames,
  });

  final SaleDetail detail;
  final Map<int, String> productNames;
}

class OperationDetailScreen extends ConsumerWidget {
  const OperationDetailScreen({required this.entry, super.key});

  final DocumentHistoryEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final sale = entry.documentType == 'sale'
        ? ref.watch(operationSaleDetailProvider(entry.id))
        : null;
    return Scaffold(
      appBar: AppBar(title: Text(_label(l10n, entry.documentType))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
          children: [
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _DetailLine(
                      label: l10n.operationsReference,
                      value: ArabicNumbers.bidiIsolate(entry.externalId),
                    ),
                    _DetailLine(
                      label: l10n.operationsDate,
                      value: _date(entry.businessDate),
                    ),
                    _DetailLine(
                      label: l10n.operationsAmount,
                      value: ArabicNumbers.formatMoney(
                        Money(entry.totalMinor),
                        currencyLabel: l10n.currencyEgp,
                      ),
                      highlight: true,
                    ),
                  ],
                ),
              ),
            ),
            if (sale != null) ...[
              const SizedBox(height: AppSpacing.s16),
              sale.when(
                loading: () => LoadingState(label: l10n.loadingStateLabel),
                error: (error, _) => ErrorState(
                  title: l10n.errorBannerTitle,
                  body: AppFailureLocalizer.message(l10n, error),
                  retryLabel: l10n.retryAction,
                  onRetry: () =>
                      ref.invalidate(operationSaleDetailProvider(entry.id)),
                ),
                data: (value) => value == null
                    ? const SizedBox.shrink()
                    : _SaleLines(details: value, l10n: l10n),
              ),
            ],
            if (entry.documentType != 'sale') ...[
              const SizedBox(height: AppSpacing.s16),
              Text(
                _supportingText(l10n, entry.documentType),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SaleLines extends StatelessWidget {
  const _SaleLines({required this.details, required this.l10n});

  final _SaleOperationDetails details;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.purchaseDetailLines,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.s8),
        for (final line in details.detail.lines)
          Card(
            margin: const EdgeInsetsDirectional.only(bottom: AppSpacing.s8),
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.s12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    details.productNames[line.productId] ??
                        '#${line.productId}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Text(
                    '${l10n.purchaseDetailQty} ${ArabicNumbers.formatQuantity(line.quantity)} ${line.unitCode}',
                  ),
                  Text(
                    '${l10n.purchaseDetailUnitPrice} ${ArabicNumbers.formatMoney(line.unitPrice, currencyLabel: l10n.currencyEgp)}',
                  ),
                  Text(
                    '${l10n.purchaseDetailLineNet} ${ArabicNumbers.formatMoney(line.lineTotal, currencyLabel: l10n.currencyEgp)}',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: context.semanticColors.sales.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            value,
            style: highlight
                ? Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700)
                : null,
          ),
        ],
      ),
    );
  }
}

String _label(AppLocalizations l10n, String type) => switch (type) {
  'sale' => l10n.dashboardDocumentSale,
  'customer_collection' => l10n.dashboardDocumentCollection,
  'expense' => l10n.dashboardDocumentExpense,
  'purchase_return' => l10n.dashboardDocumentPurchaseReturn,
  'sale_return' => l10n.dashboardDocumentSaleReturn,
  'supplier_payment' => l10n.operationsSupplierPayment,
  _ => l10n.dashboardDocumentUnknown,
};

String _supportingText(AppLocalizations l10n, String type) => switch (type) {
  'customer_collection' => l10n.quickActionCollect,
  'supplier_payment' => l10n.quickActionPaySupplier,
  'expense' => l10n.dashboardDocumentExpense,
  _ => l10n.accountsHistoryHint,
};

String _date(int value) {
  final raw = value.toString().padLeft(8, '0');
  return ArabicNumbers.bidiIsolate(
    '${raw.substring(0, 4)}-${raw.substring(4, 6)}-${raw.substring(6, 8)}',
  );
}
