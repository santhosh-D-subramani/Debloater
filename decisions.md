# Project Decisions Log

## 2026-11-30: Split APK Release CI & Keystore Handling

- **Decision**: Implemented GitHub Actions release workflow producing split APKs (`arm64-v8a`, `armeabi-v7a`, `x86_64`) signed via secrets and Base64-decoded keystore, with automatic fallback to debug signing in local environments when `key.properties` is absent. Keystore and properties patterns are reinforced in `.gitignore`.
- **Rejected alternatives**: Single universal APK; committing keystores directly; requiring manual local signing for GitHub Releases.
- **Reason for rejection**: Universal APKs are significantly larger (~3x file size) containing unneeded native libraries for end users. Committing keystores to git is an intolerable security hazard. Hardcoding release signing without fallback breaks local builds when developers don't have the production release key.
- **Reversal trigger**: If Google Play AAB bundle distribution is reintroduced as the sole distribution channel.

## 2026-11-30: Upgrade Gradle Wrapper to 9.3.1 for Flutter CI

- **Decision**: Upgraded `distributionUrl` in `android/gradle/wrapper/gradle-wrapper.properties` to `gradle-9.3.1-all.zip`, set CI JDK to Temurin 21, removed conflicting `ndk.abiFilters` from `android/app/build.gradle.kts`, and appended `--android-skip-build-dependency-validation` to `flutter build apk` in CI.
- **Rejected alternatives**: Upgrading Gradle via Android Studio GUI; keeping `ndk.abiFilters` in `defaultConfig`; staying on JDK 17.
- **Reason for rejection**: Hardcoded `ndk.abiFilters` causes direct `EvalIssueException: Conflicting configuration` when `--split-per-abi` is enabled and triggered `NoSuchMethodError` on `ApplicationExtension.getDefaultConfig()` in Gradle 9. JDK 21 is required for Gradle 9 and Kotlin 2.2+. Direct wrapper and config fixes are deterministic.
- **Reversal trigger**: Upstream Flutter changes its minimum Gradle baseline or AGP version compatibility.
