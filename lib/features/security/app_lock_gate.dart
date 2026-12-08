import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../design_system/components/app_buttons.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_failure_localizer.dart';

class AppLockGate extends ConsumerStatefulWidget {
  const AppLockGate({required this.child, super.key});

  final Widget? child;

  @override
  ConsumerState<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends ConsumerState<AppLockGate>
    with WidgetsBindingObserver {
  bool _unlocked = true;
  DateTime? _pausedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _pausedAt = DateTime.now();
      return;
    }
    if (state == AppLifecycleState.resumed && _pausedAt != null) {
      final status = ref.read(appLockStatusProvider).asData?.value;
      if (status?.enabled == true &&
          DateTime.now().difference(_pausedAt!).inMinutes >=
              status!.timeoutMinutes) {
        setState(() => _unlocked = false);
      }
      _pausedAt = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = ref.watch(appLockStatusProvider);
    status.whenData((value) {
      if (!value.enabled && !_unlocked) {
        Future.microtask(() {
          if (mounted) setState(() => _unlocked = true);
        });
      } else if (value.enabled && _unlocked && _pausedAt == null) {
        Future.microtask(() {
          if (mounted) setState(() => _unlocked = false);
        });
      }
    });
    final locked = status.asData?.value.enabled == true && !_unlocked;
    return Stack(
      fit: StackFit.expand,
      children: [
        if (widget.child != null) widget.child!,
        if (locked) const _UnlockScreen(),
      ],
    );
  }
}

class _UnlockScreen extends ConsumerStatefulWidget {
  const _UnlockScreen();

  @override
  ConsumerState<_UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends ConsumerState<_UnlockScreen> {
  final _pin = TextEditingController();
  String? _error;
  bool _pending = false;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  Future<void> _unlock() async {
    if (_pending) return;
    setState(() {
      _pending = true;
      _error = null;
    });
    try {
      final ok = await ref.read(appLockServiceProvider).verify(_pin.text);
      if (!mounted) return;
      if (ok) {
        final gate = context.findAncestorStateOfType<_AppLockGateState>();
        gate?.setState(() => gate._unlocked = true);
      } else {
        setState(() => _error = AppLocalizations.of(context).lockPinInvalid);
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = AppFailureLocalizer.message(
            AppLocalizations.of(context),
            error,
          );
        });
      }
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.gutter),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 48),
                  const SizedBox(height: AppSpacing.s12),
                  Text(
                    l10n.lockTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  TextField(
                    controller: _pin,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      labelText: l10n.lockPinLabel,
                      errorText: _error,
                    ),
                    onSubmitted: (_) => _unlock(),
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  PrimaryButton(
                    label: l10n.lockUnlockAction,
                    pendingLabel: l10n.actionPrimaryPending,
                    isPending: _pending,
                    onPressed: _unlock,
                    icon: Icons.lock_open_outlined,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
