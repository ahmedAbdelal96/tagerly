import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../services/security/security_contracts.dart';

/// Current offline license activation status.
final activationStatusProvider = FutureProvider<ActivationStatus>((ref) async {
  return ref.read(activationServiceProvider).status();
});

/// Device-bound installation request payload for issuing an offline license.
final activationRequestProvider = FutureProvider<ActivationRequest>((
  ref,
) async {
  return ref.read(activationServiceProvider).request();
});

final activationControllerProvider =
    NotifierProvider<ActivationController, AsyncValue<ActivationStatus?>>(
      ActivationController.new,
    );

class ActivationController extends Notifier<AsyncValue<ActivationStatus?>> {
  @override
  AsyncValue<ActivationStatus?> build() => const AsyncData(null);

  Future<ActivationStatus> submitToken(String rawToken) async {
    if (state.isLoading) {
      return const ActivationStatus(state: ActivationState.notActivated);
    }
    state = const AsyncLoading();
    final service = ref.read(activationServiceProvider);
    final result = await service.activate(rawToken.trim());
    state = AsyncData(result);
    if (result.isActive) {
      ref.invalidate(activationStatusProvider);
      ref.invalidate(licensedDatabaseSessionProvider);
    }
    return result;
  }
}
