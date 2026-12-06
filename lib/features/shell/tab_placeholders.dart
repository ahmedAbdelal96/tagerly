import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';

/// Minimal placeholder for the الرئيسية tab during Phase 1 foundation.
class HomePlaceholderScreen extends StatelessWidget {
  const HomePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(l10n.appTitle, style: theme.textTheme.headlineSmall),
            ),
            StatusLabel(
              label: l10n.statusDraft,
              icon: Icons.construction_outlined,
              tone: StatusTone.info,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s8),
        Text(l10n.foundationShellBadge, style: theme.textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.s16),
        Card(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homePlaceholderTitle,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.s8),
                Text(
                  l10n.homePlaceholderBody,
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s16),
        PrimaryButton(
          label: l10n.openComponentShowcase,
          icon: Icons.widgets_outlined,
          onPressed: () => context.push('/dev/showcase'),
        ),
        const SizedBox(height: AppSpacing.s12),
        SecondaryButton(
          label: l10n.openDatabaseProof,
          icon: Icons.storage_outlined,
          expand: true,
          onPressed: () => context.push('/dev/database-proof'),
        ),
        const SizedBox(height: AppSpacing.s12),
        SecondaryButton(
          label: l10n.openEditorScaffoldPreview,
          icon: Icons.edit_note_outlined,
          expand: true,
          onPressed: () => context.push('/dev/editor-preview'),
        ),
      ],
    );
  }
}

/// Minimal placeholder for العمليات, البضاعة, and الحسابات tabs.
class SectionPlaceholderScreen extends StatelessWidget {
  const SectionPlaceholderScreen({
    super.key,
    required this.title,
    required this.body,
    required this.icon,
  });

  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
      children: [
        Text(title, style: theme.textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.s16),
        EmptyState(
          icon: icon,
          title: title,
          body: body,
          actionLabel: l10n.openComponentShowcase,
          onAction: () => context.push('/dev/showcase'),
        ),
      ],
    );
  }
}
