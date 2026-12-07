import 'package:flutter/material.dart';

import '../../core/money/money.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/layouts/app_shell_scaffold.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';

/// Development-only route to verify [EditorScaffold] keyboard/back behavior.
class EditorPreviewScreen extends StatefulWidget {
  const EditorPreviewScreen({super.key});

  @override
  State<EditorPreviewScreen> createState() => _EditorPreviewScreenState();
}

class _EditorPreviewScreenState extends State<EditorPreviewScreen> {
  final _noteController = TextEditingController();
  Quantity? _quantity = Quantity.one;
  Money? _amount;
  bool _isPending = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return EditorScaffold(
      title: l10n.editorPreviewTitle,
      body: ListView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
        children: [
          Text(
            l10n.editorPreviewBody,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.s16),
          AppTextField(
            controller: _noteController,
            label: l10n.labelTextField,
            hint: l10n.hintTextField,
          ),
          const SizedBox(height: AppSpacing.s12),
          QuantityInput(
            label: l10n.labelQuantityInput,
            initialValue: _quantity,
            onChanged: (value) => setState(() => _quantity = value),
          ),
          const SizedBox(height: AppSpacing.s12),
          MoneyInput(
            label: l10n.labelMoneyInput,
            initialValue: _amount,
            onChanged: (value) => setState(() => _amount = value),
          ),
        ],
      ),
      bottomBar: PrimaryButton(
        label: l10n.editorPreviewSave,
        pendingLabel: l10n.actionPrimaryPending,
        isPending: _isPending,
        onPressed: () {
          setState(() => _isPending = true);
          AppFeedback.show(context, l10n.feedbackSavedDemo('DEV-EDITOR-01'));
          setState(() => _isPending = false);
        },
      ),
    );
  }
}
