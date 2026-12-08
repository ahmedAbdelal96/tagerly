import '../../core/errors/app_error.dart';
import '../../l10n/app_localizations.dart';

/// Maps typed backend failures to natural Egyptian Arabic user copy.
///
/// Never exposes raw exceptions, SQLite messages, or [AppFailure.debugDetail].
abstract final class AppFailureLocalizer {
  static String message(AppLocalizations l10n, Object error) {
    if (error is InsufficientCashFailure) {
      return l10n.errorInsufficientCash;
    }
    if (error is InsufficientStockFailure) {
      return l10n.errorInsufficientStock;
    }
    if (error is IdempotencyConflictFailure) {
      return l10n.errorIdempotencyConflict;
    }
    if (error is AppFailure) {
      return switch (error.code) {
        'amount_required' => l10n.errorAmountRequired,
        'insufficient_cash' => l10n.errorInsufficientCash,
        'insufficient_stock' => l10n.errorInsufficientStock,
        'idempotency_conflict' => l10n.errorIdempotencyConflict,
        'supplier_unavailable' => l10n.errorSupplierUnavailable,
        'product_unavailable' => l10n.errorProductUnavailable,
        'unit_unavailable' => l10n.errorUnitUnavailable,
        'location_unavailable' => l10n.errorLocationUnavailable,
        'purchase_net_zero_unsupported' => l10n.errorPurchaseNetZero,
        'purchase_paid_amount_invalid' => l10n.errorPurchasePaidInvalid,
        'purchase_discount_invalid' => l10n.errorPurchaseDiscountInvalid,
        'sale_net_zero_unsupported' => l10n.errorSaleNetZero,
        'sale_discount_invalid' => l10n.errorSaleDiscountInvalid,
        'price_list_unavailable' => l10n.errorPriceListUnavailable,
        'return_source_required' => l10n.errorReturnSourceRequired,
        'return_line_required' => l10n.errorReturnLineRequired,
        'activation_required' => l10n.activationRequiredNotice,
        'license_public_key_unconfigured' => l10n.activationPublicKeyMissing,
        'activation_storage_unavailable' => l10n.activationStorageUnavailable,
        'recovery_secret_too_short' => l10n.backupSecretTooShort,
        'recovery_secret_required' => l10n.backupRecoverySecretRequired,
        'recovery_secret_already_configured' =>
          l10n.backupRecoverySecretAlreadyConfigured,
        'backup_authentication_failed' => l10n.backupWrongSecret,
        'backup_invalid' => l10n.backupInvalidLabel,
        'backup_truncated' => l10n.backupCorrupted,
        'backup_version_unsupported' => l10n.backupUnsupportedVersion,
        'backup_schema_newer_than_app' => l10n.backupNewerSchema,
        'restore_failed' => l10n.restoreFailed,
        'lock_pin_invalid' => l10n.lockPinInvalid,
        'lock_throttled' => l10n.lockThrottled,
        _ => l10n.errorGenericAction,
      };
    }
    return l10n.errorGenericAction;
  }
}
