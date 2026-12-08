# Developer license issuer

The app verifies `TGRL1` Ed25519 signatures using only the public key supplied at build time through `TAGERLY_LICENSE_PUBLIC_KEY`. The private signing seed is never part of the Flutter app, test fixtures, Git, or APK.

Issue a license from an owner-controlled machine with a 32-byte base64url seed stored outside the repository:

```text
dart run tool/tagerly_license_issuer.dart \
  --private-key-file C:\secure\tagerly-license-seed.txt \
  --installation-id <device-id> \
  --license-id <owner-license-id> \
  --key-id <public-key-id> \
  --output C:\secure\activation.tgrl
```

The utility creates a permanent installation-bound license using the already-approved Q-12 contract. It does not provide subscription, renewal, revocation, or server behavior. Device replacement requires owner-controlled reissuance. Offline verification cannot provide instant revocation and is not tamper-proof against a modified APK or clock manipulation.
