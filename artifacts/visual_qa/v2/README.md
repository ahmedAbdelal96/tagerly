# Tagerly Phase 3 visual QA

Reference and Flutter captures use the shared 390x884 logical viewport. Each route folder contains the committed Stitch reference as `stitch-reference.png` and the Flutter golden as `flutter-actual.png`.

| Route | Reference | Evidence |
|---|---|---|
| Home, purchase, sale, returns | `03_home`, `08_purchase`, `07_new_sale`, `11_return` | Existing connected fixture and refreshed golden |
| Operations | `19_transactions` | Bounded document history and filters |
| Accounts | `05_customers` | Real party search/balance rows |
| Reports | `15_reports` | Real report read models, empty/product states |
| Reconciliation | `13_stock_count` | Real stock/cash expected reads, blank-vs-zero input |
| Settings | `17_settings` | Activation status and honest capability navigation |

The screen test is `test/widget/phase_3_remaining_screens_test.dart`. It uses an in-memory SQLite database through the licensed session override for deterministic test evidence; production widgets do not use fabricated success or mock business data. Android/profile rendering and TalkBack remain device checks because no Android device is connected in this workspace.
