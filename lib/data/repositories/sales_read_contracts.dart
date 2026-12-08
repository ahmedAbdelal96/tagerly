import '../../core/money/money.dart';

final class PriceListSummary {
  const PriceListSummary({
    required this.id,
    required this.code,
    required this.name,
    required this.kind,
    required this.currencyCode,
  });

  final int id;
  final String code;
  final String name;
  final String kind;
  final String currencyCode;
}

final class SaleProductPickerCursor {
  const SaleProductPickerCursor({
    required this.normalizedName,
    required this.productId,
    required this.unitCode,
  });

  final String normalizedName;
  final int productId;
  final String unitCode;
}

final class SaleProductPickerItem {
  const SaleProductPickerItem({
    required this.productId,
    required this.code,
    required this.name,
    required this.unitCode,
    required this.price,
    required this.availableQuantity,
  });

  final int productId;
  final String code;
  final String name;
  final String unitCode;
  final Money price;
  final Quantity availableQuantity;
}

final class SaleProductPickerPage {
  const SaleProductPickerPage({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  final List<SaleProductPickerItem> items;
  final SaleProductPickerCursor? nextCursor;
  final bool hasMore;
}

final class CustomerAccountSummary {
  const CustomerAccountSummary({
    required this.customerId,
    required this.amountOwed,
    required this.credit,
  });

  final int customerId;
  final Money amountOwed;
  final Money credit;
}

final class CustomerStatementCursor {
  const CustomerStatementCursor({
    required this.effectiveAtEpoch,
    required this.postingSequence,
    required this.id,
  });

  final int effectiveAtEpoch;
  final int postingSequence;
  final int id;
}

final class CustomerStatementEntry {
  const CustomerStatementEntry({
    required this.id,
    required this.documentId,
    required this.externalId,
    required this.kind,
    required this.businessDate,
    required this.amount,
    required this.amountOwedChange,
    required this.creditChange,
    required this.amountOwedAfter,
    required this.creditAfter,
  });

  final int id;
  final int documentId;
  final String externalId;
  final String kind;
  final int businessDate;
  final Money amount;
  final Money amountOwedChange;
  final Money creditChange;
  final Money amountOwedAfter;
  final Money creditAfter;
}

final class CustomerStatementPage {
  const CustomerStatementPage({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
    required this.openingAmountOwed,
    required this.openingCredit,
    required this.closingAmountOwed,
    required this.closingCredit,
  });

  final List<CustomerStatementEntry> items;
  final CustomerStatementCursor? nextCursor;
  final bool hasMore;
  final Money openingAmountOwed;
  final Money openingCredit;
  final Money closingAmountOwed;
  final Money closingCredit;
}

final class SalesTotals {
  const SalesTotals({
    required this.sales,
    required this.collected,
    required this.grossProfit,
  });

  final Money sales;
  final Money collected;
  final Money grossProfit;
}

final class SaleDetailLine {
  const SaleDetailLine({
    required this.productId,
    required this.unitCode,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  final int productId;
  final String unitCode;
  final Quantity quantity;
  final Money unitPrice;
  final Money lineTotal;
}

final class SaleDetail {
  const SaleDetail({
    required this.documentId,
    required this.customerId,
    required this.businessDate,
    required this.total,
    required this.paid,
    required this.amountDue,
    required this.lines,
  });

  final int documentId;
  final int? customerId;
  final int businessDate;
  final Money total;
  final Money paid;
  final Money amountDue;
  final List<SaleDetailLine> lines;
}

final class CurrentCash {
  const CurrentCash({required this.cashboxCode, required this.balance});

  final String cashboxCode;
  final Money balance;
}
