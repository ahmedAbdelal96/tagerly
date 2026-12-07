# Tagerly Development Setup (Windows)

**Date:** 6 December 2026; Phase 1.1 validation update: 7 December 2026
**Status:** Local Windows toolchain installed and verified with `flutter doctor -v`; Android Gradle APK build and on-device execution have documented environment blockers below.

## Installed Toolchain

| Component | Version / Source | Location |
|---|---|---|
| Flutter SDK | `3.50.2` (stable, rev `7ba05ddf9b`, Dart `3.14.2`, DevTools `2.61.0`) | `C:\src\flutter` |
| JDK | Microsoft OpenJDK `17.0.21.103` (`17.0.21.1+2-LTS`) | `C:\Program Files\Microsoft\jdk-17.0.21.103-hotspot` |
| Android Command-line Tools | `17093898_latest` | `C:\Android\Sdk\cmdline-tools\latest` |
| Android Platform-Tools (ADB) | `37.0.3-16887417` (ADB `1.0.41`) | `C:\Android\Sdk\platform-tools` |
| Android Platforms & Build-Tools | `platforms;android-36`, `platforms;android-35`, `build-tools;35.0.0` | `C:\Android\Sdk` |
| Git | `2.36.1.windows.1` | `C:\Program Files\Git\cmd\git.exe` |

User environment variables configured: `JAVA_HOME`, `ANDROID_HOME`, `ANDROID_SDK_ROOT`, and `PATH` entries for Flutter, JDK, `platform-tools`, and `cmdline-tools\latest\bin`.

## `flutter doctor -v` Summary

- `[√]` Flutter (Channel stable, `3.50.2`, Dart `3.14.2`, `enable-native-assets` enabled)
- `[√]` Windows Version (Windows 11 or higher, 26H2)
- `[√]` Android toolchain (`C:\Android\Sdk`, `android-36`, `build-tools 35.0.0`, OpenJDK `17.0.21.1`, all Android licenses accepted)
- `[√]` Chrome (`158.0.8127.37`)
- `[X]` Visual Studio (not installed; Windows desktop build is out of Phase 1 delivery scope)
- `[√]` Connected devices: Windows, Chrome, Edge (`adb devices` shows no physical Android device or running emulator; `emulator.exe` is not installed)

Phase 1.1 confirmed the same inventory: `flutter devices` lists only Windows, Chrome and Edge; `adb devices -l` is empty; `C:\Android\Sdk\emulator\emulator.exe` is absent.

## Verified Commands

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format lib test integration_test
flutter analyze
flutter test
```

## Environment Blockers

1. **Java / Git TLS Trust-Chain for GitHub & Gradle Wrapper:** `flutter build apk --debug` failed during Gradle wrapper download (`https://services.gradle.org/distributions/gradle-9.5.0-all.zip` → `github.com`) with `javax.net.ssl.SSLHandshakeException: PKIX path building failed`. The same TLS CA chain error occurred on `git ls-remote https://github.com/ahmedAbdelal96/tagerly.git/`.
2. **No Android Device or Emulator:** `adb devices` returned no attached device and `C:\Android\Sdk\emulator\emulator.exe` is not installed, so `flutter test integration_test/app_smoke_test.dart` could not run (`No supported devices connected`).

## Phase 1.1 verification notes

- `flutter build apk --debug` and `flutter build apk --release` were both retried on 7 December 2026 and stopped before the Gradle distribution download completed.
- `curl` can reach `services.gradle.org`, but the redirect to GitHub presents a certificate issued by the local Fortinet appliance. The Fortinet root was not found in the inspected Windows or Java trust stores, producing Java `SSLHandshakeException` / `PKIX path building failed` and the same failure for `git ls-remote`.
- The safe remedy is to obtain the organization-approved CA through the managed trust process and install it in the appropriate Windows/Java/Git stores. Do not disable certificate validation or add an insecure repository.
- The wrapper now records the official Gradle 9.5.0 `-all` checksum. This protects the distribution once the trust chain is repaired; it does not bypass TLS validation.
