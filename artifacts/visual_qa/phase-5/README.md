# Phase 5 visual evidence

Capture source: `e898b2f` plus the Phase 5 working tree before delivery commit.

Capture timestamp: `2026-12-08T16:31:40Z`.

All images are full application viewport captures at logical size `390x884`, device pixel ratio `1`, using the locally bundled Cairo font.

| Evidence | File | Dimensions |
| --- | --- | --- |
| Activation request and offline activation entry | `activation-390x884.png` | 390x884 |
| Backup and restore history UI with a valid manual entry | `backup-390x884.png` | 390x884 |

The backup security behavior itself is covered by
`test/security/phase_5_data_protection_test.dart` with encrypted file-backed
fixtures. The visual backup screen uses a deterministic valid history entry so
the screenshot remains independent of platform file pickers.

Android SAF save/pick/share and Android Keystore/WorkManager behavior remain
device/emulator verification items; these screenshots do not claim Android
verification.
