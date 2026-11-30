# Project Decisions Log

## 2026-11-30: Split APK Release CI & Keystore Handling

- **Decision**: Implemented GitHub Actions release workflow producing split APKs (`arm64-v8a`, `armeabi-v7a`, `x86_64`) signed via secrets and Base64-decoded keystore, with automatic fallback to debug signing in local environments when `key.properties` is absent. Keystore and properties patterns are reinforced in `.gitignore`.
- **Rejected alternatives**: Single universal APK; committing keystores directly; requiring manual local signing for GitHub Releases.
- **Reason for rejection**: Universal APKs are significantly larger (~3x file size) containing unneeded native libraries for end users. Committing keystores to git is an intolerable security hazard. Hardcoding release signing without fallback breaks local builds when developers don't have the production release key.
- **Reversal trigger**: If Google Play AAB bundle distribution is reintroduced as the sole distribution channel.

## 2026-11-30: Align Gradle 8.14 with AGP 8.13.1 and Fix Self-Evaluation

- **Decision**: Pinned Gradle wrapper to `8.14` in `android/gradle/wrapper/gradle-wrapper.properties` to maintain binary compatibility with AGP `8.13.1`, guarded `evaluationDependsOn(":app")` in `android/build.gradle.kts` (`if (project.path != ":app")`), removed conflicting `ndk.abiFilters`, and used `--android-skip-build-dependency-validation` in CI.
- **Rejected alternatives**: Upgrading Gradle to 9.3.1 with AGP 8.13.1; removing evaluationDependsOn entirely without testing plugins.
- **Reason for rejection**: AGP 8.13.1 is strictly built for Gradle 8.14. Gradle 9 breaks binary compatibility with AGP 8.x (`ApplicationExtension.getDefaultConfig()` bytecode mismatch). Unguarded `subprojects { project.evaluationDependsOn(":app") }` caused `:app` to evaluate on itself at line 55.
- **Reversal trigger**: When upgrading AGP to 9.x once Flutter and all plugin ecosystems officially transition.
