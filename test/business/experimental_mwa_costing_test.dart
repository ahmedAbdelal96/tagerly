import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/business/pricing/experimental_mwa_costing.dart';
import 'package:tagerly/core/money/money.dart';

void main() {
  test('keeps latest price separate from MWA carrying cost arithmetic', () {
    final state = ExperimentalMwaState.empty
        .receive(
          quantity: Quantity.fromWhole(100),
          totalCost: const Money(4000000),
        )
        .receive(
          quantity: Quantity.fromWhole(100),
          totalCost: const Money(5000000),
        );

    final issue = state.issue(Quantity.fromWhole(80));

    expect(issue.releasedCost.minorUnits, 3600000);
    expect(issue.remaining.quantity.milliUnits, 120000);
    expect(issue.remaining.inventoryValue.minorUnits, 5400000);
    // The latest actual purchase price is a separate source-price projection:
    // it is 500 EGP, while the remaining MWA average is 450 EGP.
  });

  test('fully depleting a pool releases all remaining value', () {
    final state = ExperimentalMwaState.empty.receive(
      quantity: Quantity.fromWhole(3),
      totalCost: const Money(100),
    );

    final issue = state.issue(Quantity.fromWhole(3));

    expect(issue.releasedCost.minorUnits, 100);
    expect(issue.remaining.quantity, Quantity.zero);
    expect(issue.remaining.inventoryValue, Money.zero);
  });

  test('rejects invalid or insufficient movements', () {
    expect(
      () => ExperimentalMwaState.empty.receive(
        quantity: Quantity.zero,
        totalCost: Money.zero,
      ),
      throwsArgumentError,
    );
    expect(
      () => ExperimentalMwaState.empty.receive(
        quantity: Quantity.one,
        totalCost: const Money(-1),
      ),
      throwsArgumentError,
    );
    expect(
      () => ExperimentalMwaState.empty.issue(Quantity.one),
      throwsStateError,
    );
    expect(
      () => ExperimentalMwaState.empty
          .receive(quantity: Quantity.one, totalCost: Money.zero)
          .issue(Quantity.fromWhole(2)),
      throwsStateError,
    );
  });
}

