import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatting/arabic_numbers.dart';
import '../../data/repositories/returns_read_contracts.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_colors.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';
import 'purchase_history_providers.dart';

/// Read-only detail view for a saved purchase invoice.
class PurchaseDetailScreen extends ConsumerWidget {
  const PurchaseDetailScreen({super.key, required this.documentId});

  final int documentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final asyncDetail = ref.watch(purchaseDetailProvider(documentId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.purchaseDetailTitle)),
      body: SafeArea(
        child: asyncDetail.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.s24),
              child: ErrorState(
                title: l10n.errorBannerTitle,
                body: AppFailureLocalizer.message(l10n, error),
                retryLabel: l10n.retryAction,
                onRetry: () =>
                    ref.invalidate(purchaseDetailProvider(documentId)),
              ),
            ),
          ),
          data: (vm) {
            if (vm == null) {
              return Center(
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(AppSpacing.s24),
                  child: EmptyState(
                    title: l10n.emptyStateTitle,
                    body: l10n.purchasesEmptyBody,
                  ),
                ),
              );
            }
            final doc = vm.detail.document;
            final lines = vm.detail.lines;
            return ListView(
              padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
              children: [
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DetailRow(
                          label: l10n.purchaseDetailDocCode,
                          value: ArabicNumbers.bidiIsolate(doc.externalId),
                        ),
                        const SizedBox(height: AppSpacing.s8),
                        _DetailRow(
                          label: l10n.purchaseDetailDate,
                          value: _formatDate(doc.businessDate),
                        ),
                        const SizedBox(height: AppSpacing.s8),
                        _DetailRow(
                          label: l10n.purchaseNetLabel,
                          value: ArabicNumbers.formatMoney(
                            doc.total,
                            currencyLabel: l10n.currencyEgp,
                          ),
                          highlight: true,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.s20),
                Text(
                  l10n.purchaseDetailLines,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.s8),
                for (final line in lines) ...[
                  _PurchaseDetailLineCard(
                    line: line,
                    productName:
                        vm.productNames[line.productId] ?? '#${line.productId}',
                  ),
                  const SizedBox(height: AppSpacing.s8),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.s8),
        Text(
          value,
          style:
              (highlight
                      ? theme.textTheme.titleMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        )
                      : theme.textTheme.bodyLarge) ??
                  const TextStyle(),
        ),
      ],
    );
  }
}

class _PurchaseDetailLineCard extends StatelessWidget {
  const _PurchaseDetailLineCard({
    required this.line,
    required this.productName,
  });

  final ReturnSourceLine line;
  final String productName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(productName, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.s8),
            Wrap(
              spacing: AppSpacing.s16,
              runSpacing: AppSpacing.s4,
              children: [
                Text(
                  '${l10n.purchaseDetailQty} ${ArabicNumbers.formatQuantity(line.sourceQuantity)} ${line.unitCode}',
                  style: theme.textTheme.bodyMedium,
                ),
                if (line.remainingBonus.milliUnits > 0)
                  Text(
                    '${l10n.purchaseDetailBonus} ${ArabicNumbers.formatQuantity(line.remainingBonus)}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                Text(
                  '${l10n.purchaseDetailUnitPrice} ${ArabicNumbers.formatMoney(line.originalUnitPrice, currencyLabel: l10n.currencyEgp)}',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            _DetailRow(
              label: l10n.purchaseDetailLineNet,
              value: ArabicNumbers.formatMoney(
                line.originalNet,
                currencyLabel: l10n.currencyEgp,
              ),
              highlight: true,
            ),
          ],
        ),
      ),
    );
  }
}

String _formatDate(int yyyymmdd) {
  final raw = yyyymmdd.toString().padLeft(8, '0');
  if (raw.length != 8) return raw;
  return ArabicNumbers.bidiIsolate(
    '${raw.substring(0, 4)}-${raw.substring(4, 6)}-${raw.substring(6, 8)}',
  );
}
