import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../app/bootstrap/app_providers.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/components/app_inputs.dart';
import '../../design_system/components/app_indicators.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

Future<PartySummary?> showPartyFormSheet(
  BuildContext context,
  WidgetRef ref, {
  required String kind,
  PartyDetails? details,
}) {
  return showModalBottomSheet<PartySummary>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _PartyFormSheet(kind: kind, details: details),
  );
}

class _PartyFormSheet extends ConsumerStatefulWidget {
  const _PartyFormSheet({required this.kind, this.details});

  final String kind;
  final PartyDetails? details;

  @override
  ConsumerState<_PartyFormSheet> createState() => _PartyFormSheetState();
}

class _PartyFormSheetState extends ConsumerState<_PartyFormSheet> {
  late final TextEditingController _name;
  late final TextEditingController _code;
  late final TextEditingController _phone;
  late final TextEditingController _address;
  String? _error;
  bool _pending = false;

  @override
  void initState() {
    super.initState();
    final party = widget.details?.party;
    _name = TextEditingController(text: party?.name ?? '');
    _code = TextEditingController(
      text:
          party?.code ??
          '${widget.kind == 'customer' ? 'CUS' : 'SUP'}-${DateTime.now().millisecondsSinceEpoch % 100000}',
    );
    _phone = TextEditingController(text: party?.phone ?? '');
    _address = TextEditingController(text: widget.details?.address ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_pending) return;
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _error = l10n.productRequiredName);
      return;
    }
    setState(() {
      _pending = true;
      _error = null;
    });
    try {
      final session = await ref.read(licensedDatabaseSessionProvider.future);
      final now = DateTime.now().millisecondsSinceEpoch;
      final party = widget.details;
      final id = party == null
          ? await session.write(
              (db) => BackendReadRepository(db).createParty(
                code: _code.text,
                name: name,
                kind: widget.kind,
                phone: _phone.text,
                address: _address.text,
                nowEpoch: now,
              ),
              operationCode: 'party.create',
            )
          : party.party.id;
      if (party != null) {
        await session.write(
          (db) => BackendReadRepository(db).updateParty(
            partyId: party.party.id,
            name: name,
            phone: _phone.text,
            address: _address.text,
          ),
          operationCode: 'party.update',
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(
        PartySummary(
          id: party?.party.id ?? id,
          code: party?.party.code ?? _code.text.trim(),
          name: name,
          kind: party?.party.kind ?? widget.kind,
          phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
          active: party?.party.active ?? true,
        ),
      );
    } catch (error) {
      if (mounted) {
        setState(() {
          _pending = false;
          _error = AppFailureLocalizer.message(l10n, error);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isCustomer = widget.kind == 'customer';
    final inset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        AppSpacing.gutter,
        AppSpacing.s16,
        AppSpacing.gutter,
        AppSpacing.gutter + inset,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.details == null
                  ? l10n.accountsCreateTitle
                  : l10n.accountsEditTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s12),
            if (_error != null) ...[
              ErrorBanner(title: l10n.errorBannerTitle, body: _error!),
              const SizedBox(height: AppSpacing.s8),
            ],
            AppTextField(
              controller: _name,
              label: isCustomer
                  ? l10n.customerNameLabel
                  : l10n.supplierNameLabel,
              enabled: !_pending,
            ),
            const SizedBox(height: AppSpacing.s8),
            AppTextField(
              controller: _code,
              label: l10n.accountsCodeLabel,
              enabled: widget.details == null && !_pending,
              textDirection: TextDirection.ltr,
            ),
            const SizedBox(height: AppSpacing.s8),
            AppTextField(
              controller: _phone,
              label: l10n.accountsPhoneLabel,
              enabled: !_pending,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
            ),
            const SizedBox(height: AppSpacing.s8),
            AppTextField(
              controller: _address,
              label: l10n.accountsAddressLabel,
              enabled: !_pending,
            ),
            const SizedBox(height: AppSpacing.s16),
            PrimaryButton(
              label: isCustomer
                  ? l10n.accountsSaveCustomer
                  : l10n.accountsSaveSupplier,
              pendingLabel: l10n.actionPrimaryPending,
              isPending: _pending,
              onPressed: _save,
              icon: Icons.save_outlined,
            ),
          ],
        ),
      ),
    );
  }
}
