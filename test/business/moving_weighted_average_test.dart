import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/business/pricing/moving_weighted_average.dart';
import 'package:tagerly/core/money/money.dart';

void main() {
  test('uses exact moving average and consumes the final remainder', () {
    var pool = MwaCostPool.empty
        .receive(
          quantity: Quantity.fromWhole(100),
          carryingValue: const Money(4000000),
        )
        .receive(
          quantity: Quantity.fromWhole(100),
          carryingValue: const Money(5000000),
        );

    final issue = pool.issue(Quantity.fromWhole(80));
    expect(issue.releasedCost, const Money(3600000));
    expect(issue.remaining.quantity, Quantity.fromWhole(120));
    expect(issue.remaining.carryingValue, const Money(5400000));

    final fractional = issue.remaining.issue(const Quantity(333));
    final finalIssue = fractional.remaining.issue(
      fractional.remaining.quantity,
    );
    expect(
      fractional.releasedCost + finalIssue.releasedCost,
      issue.remaining.carryingValue,
    );
    expect(finalIssue.remaining.quantity, Quantity.zero);
    expect(finalIssue.remaining.carryingValue, Money.zero);
  });

  test('rejects negative stock and zero quantity issues', () {
    final pool = MwaCostPool.empty.receive(
      quantity: Quantity.one,
      carryingValue: const Money(10),
    );
    expect(() => pool.issue(Quantity.zero), throwsArgumentError);
    expect(() => pool.issue(Quantity.fromWhole(2)), throwsStateError);
  });
}
