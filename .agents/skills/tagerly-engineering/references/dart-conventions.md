# Dart and Flutter conventions

## Naming
| Item | Rule | Example |
|---|---|---|
| Dart file/directory | lower_snake_case | `purchase_price_repository.dart` |
| Type / enum / extension | UpperCamelCase | `PurchasePriceRepository` |
| Function / variable / provider / constant | lowerCamelCase | `latestPurchasePriceProvider` |
| Private declaration | leading underscore | `_allocateDiscount` |
| Boolean | affirmative predicate | `isPosted`, `hasStock`, `canSave` |
| SQL table/column/index | snake_case, explicit stable SQL name | `purchase_price_events`, `idx_stock_movements_product_date` |
| ARB key | meaningful lowerCamelCase | `saleSaveButton`, `customerBalanceLabel` |
| Test file | subject + `_test.dart` | `purchase_price_repository_test.dart` |

Use English for identifiers and technical comments, natural Arabic for localized UI only. Preserve established domain vocabulary (`customer`, `supplier`, `product`, `purchase`, `sale`, `collection`, `stockLocation`, `reconciliation`). Avoid vague `data`, `item`, `obj`, `process` when a domain name is available. Name units in scalar fields (`amountMinor`, `quantityScaled`, `effectiveAtEpoch` with epoch unit documented). Use verbs for commands (`postPurchase`, `recordCollection`), noun-like reads (`customerBalance`, `listTransactions`). Do not introduce `get`/`fetch` variants for the same action. Use `Screen` for a route, `Controller`/`Notifier` for state owners as established, `Repository` for persistence contracts/implementations according to existing pattern, `Dao` for data access. Use consistent `Id` spelling in Dart and `_id` in SQL.

## Files and layout
- Match existing module paths. Example only: `features/sales/sale_screen.dart`, `sale_controller.dart`, `widgets/sale_line_editor.dart`; `business/sales/post_sale.dart`; `data/database/daos/sales_dao.dart`. Do not generate empty folders. One cohesive primary responsibility per file, tightly related private types may stay together. Extract when responsibilities diverge, not by arbitrary length.
- Use `dart format`; import ordering per Effective Dart: SDK, packages, relative groups; keep repo import convention, avoid `../` spaghetti and large barrel exports that hide dependency edges. Generated files are generator-owned. Do not change file naming convention just for a task.
- Prefer named parameters for ambiguous values, explicit return types for public APIs, final locals when not reassigned, const for immutable values where meaningful, narrowly scoped variables. Avoid `async` on purely synchronous calculations; await required futures, cancel subscriptions/controllers, handle async races.

## Comments and documentation
- Use `///` for public contracts with non-obvious behavior; first sentence summarizes purpose, then units, preconditions, side effects, transaction ownership, error/retry semantics when relevant. Link symbols using `[Name]`. Document policies by ID and link the authoritative doc rather than copying it.
- Use `//` for WHY: constraints, rounding tie-breaks, index/order rationale, non-obvious platform behavior, compatibility and failure recovery. Do not narrate obvious code or put a comment on every line. No decorative banners, AI-generated boilerplate, commented-out code or stale claims. TODO needs a tracked issue/decision and trigger; never defer a critical invariant as TODO.
- Example (illustrative, not a new interface):
```dart
/// Posts a purchase and its inventory effects atomically.
///
/// Replaying [operationId] with the same payload returns the original result.
/// A different payload with that ID is rejected.
Future<PurchaseResult> postPurchase(PurchaseDraft draft, String operationId);
```
- Good SQL comment: `// The composite index matches the cursor order; preserve the tie-breaker.` Bad: `// Select transactions.`
- Fix misleading comments when changing behavior. Do not document unverified performance as fact.

References: [Effective Dart style](https://dart.dev/effective-dart/style), [documentation](https://dart.dev/effective-dart/documentation), [design](https://dart.dev/effective-dart/design), [Flutter architecture](https://docs.flutter.dev/app-architecture/recommendations).
