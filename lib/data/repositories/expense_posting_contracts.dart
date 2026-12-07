import '../../core/money/money.dart';

/// Stable category shown by a future simple expense picker.
final class ExpenseCategory {
  const ExpenseCategory({
    required this.id,
    required this.code,
    required this.name,
    required this.isActive,
    required this.isSystem,
  });

  final int id;
  final String code;
  final String name;
  final bool isActive;
  final bool isSystem;
}

final class ExpenseCategoryCreateCommand {
  const ExpenseCategoryCreateCommand({
    required this.code,
    required this.name,
    required this.createdAtEpoch,
  });

  final String code;
  final String name;
  final int createdAtEpoch;
}

final class ExpenseCategoryRenameCommand {
  const ExpenseCategoryRenameCommand({
    required this.categoryId,
    required this.name,
  });

  final int categoryId;
  final String name;
}

final class ExpenseCategoryActivationCommand {
  const ExpenseCategoryActivationCommand({
    required this.categoryId,
    required this.isActive,
  });

  final int categoryId;
  final bool isActive;
}

final class ExpensePostingCommand {
  const ExpensePostingCommand({
    required this.operationId,
    required this.categoryId,
    required this.amount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
    this.cashboxCode = 'main',
    this.note,
  });

  final String operationId;
  final int categoryId;
  final Money amount;
  final String currencyCode;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String? note;
}

final class ExpensePostingResult {
  const ExpensePostingResult({
    required this.operationId,
    required this.documentId,
    required this.amount,
    required this.categoryCode,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money amount;
  final String categoryCode;
  final bool wasExisting;
}

final class OwnerWithdrawalCommand {
  const OwnerWithdrawalCommand({
    required this.operationId,
    required this.amount,
    required this.businessDate,
    required this.effectiveAtEpoch,
    required this.postedAtEpoch,
    this.currencyCode = 'EGP',
    this.cashboxCode = 'main',
    this.note,
  });

  final String operationId;
  final Money amount;
  final String currencyCode;
  final String cashboxCode;
  final int businessDate;
  final int effectiveAtEpoch;
  final int postedAtEpoch;
  final String? note;
}

final class OwnerWithdrawalResult {
  const OwnerWithdrawalResult({
    required this.operationId,
    required this.documentId,
    required this.amount,
    required this.wasExisting,
  });

  final String operationId;
  final int documentId;
  final Money amount;
  final bool wasExisting;
}
