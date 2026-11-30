# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),  
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [8.17.36] - 2026-11-30
### Chore & Build
- **Upgrade Android Build Stack to AGP 9.1.0 and Gradle 9.3.1:**
  - Upgraded Android Gradle Plugin to `9.1.0` and Kotlin plugin to `2.3.20` in `android/settings.gradle.kts`.
  - Upgraded Gradle distribution wrapper to `9.3.1-all` in `android/gradle/wrapper/gradle-wrapper.properties`.
  - Added Foojay toolchain resolver plugin and configured Gradle daemon JVM to JDK 21 in `android/gradle/gradle-daemon-jvm.properties`.
  - Migrated deprecated `kotlinOptions` to modern `kotlin { compilerOptions { jvmTarget = JVM_17 } }` in `android/app/build.gradle.kts`.

## [8.17.35] - 2026-11-30
### Chore & CI
- **Automated Split APK Release Workflow:**
  - Added GitHub Actions workflow (`.github/workflows/android-release.yml`) for building split release APKs (`arm64-v8a`, `armeabi-v7a`, `x86_64`) with automated GitHub Releases on tags.
  - Included interactive architecture guide and SHA-256 checksum generation in release notes.
  - Configured Gradle signing config fallback in `android/app/build.gradle.kts` for secure release signing using `key.properties`.
  - Reinforced `.gitignore` patterns for keystores and secret property files.
  - Aligned Gradle distribution wrapper to `8.14` for binary compatibility with AGP `8.13.1`, guarded subproject evaluation against `:app` self-dependency in `android/build.gradle.kts`, removed conflicting `ndk.abiFilters` in `build.gradle.kts` to allow clean split APK generation, and enabled `--android-skip-build-dependency-validation` in release step.

## [8.17.34] - 2026-11-30
### Refactor & Clean
- **Clean Open-Source Release:**
  - Removed all advertising setup, keys, AdMob permissions, and meta-data.
  - Completely removed Firebase Analytics and associated telemetry services.
  - Removed internal distribution scripts and unnecessary files.
  - Streamlined Remote Config for open-source community UAD sync and GitHub overrides.

## [8.17.33] - 2026-10-30
### Feat
- **Bundled Asset UAD List Synchronized with Overrides:**
  - Synchronized offline bundled `assets/uad_lists.json` with `uad_overrides.json`, immediately classifying 17 manufacturer-restricted packages as `CantUninstall` on cold starts without waiting for cloud sync.
- **Dynamic Action Icons & Direct Per-App Actions in Analyse Screen:**
  - Added dedicated **Disable** (`Icons.pause_circle_outline_rounded`), **Uninstall with Data** (`Icons.delete_sweep_rounded`), and **Uninstall** (`Icons.delete_outline_rounded`) action buttons on each app row in the Analyse screen. Users can now directly disable, uninstall while keeping data, or permanently uninstall specific apps with one tap without having to scroll to the top menu to toggle removal modes.
  - Action buttons dynamically adapt styling and highlights based on the active session method (`tertiaryContainer` for Disable, `primaryContainer` for Keep Data, `error` tonal for Uninstall).
  - Updated the batch removal button in `_RemoveControls` to dynamically reflect the selected mode with tailored icons, theme colors, and localized plural labels (`disableAppsButton`).
  - Added a non-interactive restriction shield (`Icons.shield_outlined`) with warning tooltip for `CantUninstall` apps on the review list.

### Fix
- **History Provider In-Place Update Guard:**
  - Hardened `CopiedHistoryNotifier.addRemovalRecord` to only replace previous history entries in-place when the preceding record was a pending selection session (`method == 'selected'`), preserving separate entries when executing consecutive identical removals.

## [8.17.32] - 2026-10-30
### Feat
- **Manufacturer-Protected App Categorization & Safety Overrides:**
  - Expanded `uad_overrides.json` (hosted on GitHub raw for instant over-the-air governance) with verified OEM-restricted packages reclassified from `Recommended` to `CantUninstall` (`com.vivo.appstore`, `com.vivo.globalsearch`, `com.bbk.cloud`, `com.vivo.floatingball`, `com.vivo.magazine`, `com.samsung.android.fmm`, `com.sec.enterprise.knox.cloudmdm.smdms`, `com.samsung.android.spayfw`, `com.knox.vpn.proxyhandler`, `com.coloros.bootreg`, `com.nearme.gamecenter`, `com.oplus.olc`, `com.oplus.gesture`, `com.heytap.market`, `com.transsion.fmradio`, `tech.palm.id`, `com.transsion.aivoiceassistant`).
- **Material 3 Manufacturer-Protected Banner & Details Sheet Guard:**
  - Added `ManufacturerProtectedBanner` prominently rendered above the list in the "Wont Uninstall" category on the Home screen to proactively educate users on Android framework and SELinux user restrictions (`DELETE_FAILED_USER_RESTRICTED`), preventing negative reviews.
  - Hardened `AppDetailsSheet` to display an informative protection badge and suppress the "Remove" button on manufacturer-locked packages.
  - Added localized empty state (`noCantUninstallAppsFound`) for devices without OEM-restricted packages.

### Fix
- **Demote Offline Overrides Sync Log to Warning:**
  - Demoted `_log.e` to `_log.w` in `uad_api.dart` during background overrides network sync to prevent expected offline timeouts from logging false-positive non-fatal issues in Firebase Crashlytics (`c724fc2a40796025087af24d6aebcd22`).

## [8.17.31] - 2026-10-29
### Fix
- **Remove Orphaned Play Billing Permission:**
  - Removed `<uses-permission android:name="com.android.vending.BILLING"/>` and legacy `ProxyBillingActivity` stubs from `AndroidManifest.xml`. With in-app purchases disabled, retaining this permission triggered Google Play's automated deprecation warning regarding legacy AIDL billing interfaces.
- **R8 ProGuard Rules for Flutter Deferred Components:**
  - Added `-dontwarn com.google.android.play.core.**` to `proguard-rules.pro` to prevent R8 code minification failures on Flutter's optional deferred components Play Core stubs.

## [8.17.30] - 2026-10-28
### Feat
- **App Download / Install Origin Telemetry:**
  - Added installer store detection via `PackageInfo.fromPlatform().installerStore` to identify whether the app was installed from Google Play (`com.android.vending`), Amazon Appstore (`com.amazon.venezia`), Samsung Galaxy Store (`com.sec.android.app.samsungapps`), Huawei AppGallery (`com.huawei.appmarket`), Xiaomi GetApps (`com.xiaomi.market`), F-Droid, sideloaded APK file installer, or direct ADB.
  - Recorded install origin in Firebase Analytics as persistent user properties (`install_source`, `installer_package`) and logged an `app_install_source` event (`source`, `installer_package`, `is_play_store`) for segmenting analytics, retention, and crash rates by distribution channel.
  - Added `installer_store` and `is_google_play_install` custom keys to Firebase Crashlytics on startup to immediately contextualize crashes and distinguish legitimate Play Store installs from third-party repacked/sideloaded APKs.
  - Included the installer source in the diagnostic report in `Diagnostics.buildReport()`.

### Fix
- **Native Library Extraction & MissingLibraryException Prevention:**
  - Set `android:extractNativeLibs="false"` in `AndroidManifest.xml` and `packaging.jniLibs.useLegacyPackaging = false` in `build.gradle.kts` to keep native binaries page-aligned and uncompressed for direct memory-mapping on Android 12+ and 64-bit Google Pixel devices.
  - Explicitly declared `ndk.abiFilters` for `armeabi-v7a`, `arm64-v8a`, and `x86_64` to ensure 64-bit Google Pixel binaries (`arm64-v8a`) are never omitted.
  - Added `proguard-rules.pro` with `-keep` directives for `com.getkeepsafe.relinker` and `io.flutter.embedding.engine` to prevent R8 from stripping or obfuscating native loader classes.
  - Hardened `DebloaterApplication.java` to terminate cleanly on corrupted sideloaded split-APK installs missing native binaries on the main UI thread after reporting to Crashlytics, preventing system ANRs.

## [8.17.29] - 2026-10-28
### Fix
- **Resolve and Close All Crashlytics Issues:**
  - Converted `FirebaseHelper.recordRemovalFailure` and `recordAppsLoadFailure` to Crashlytics breadcrumb logs and custom keys rather than calling `recordError`. Prevents expected Android OS device policy restrictions (such as Samsung Knox MDM preventing package uninstall) and slow-device load states from registering as false-positive crashes and degrading crash-free user percentage.
  - Extended installed apps fetching timeout from 15s to 30s in `home_provider.dart` to accommodate budget devices with large numbers of installed packages, and logged timeout occurrences as warnings (`_log.w`).
  - In `remote_config.dart`, safely logged startup network errors as warnings rather than reporting fatal errors to Crashlytics on offline cold starts.
  - In `DebloaterApplication.java`, intercepted `MissingLibraryException` and `UnsatisfiedLinkError` in native uncaught exception handling for corrupted split-APK third-party installations.
  - Closed all 9 outstanding unclosed issues in Firebase Crashlytics.

## [8.17.28] - 2026-10-28
### Chore
- **Disable In-App Purchases and RevenueCat Integration:**
  - Commented out `purchases_flutter` and `purchases_ui_flutter` dependencies and all related native purchase, entitlement, and paywall code pending merchant and payment setup.
  - Safely stubbed `RevenueCatGate.isEnabled`, `ensureConfigured()`, `userPremiumProvider`, and `paywall.dart` so all premium gates cleanly evaluate to free mode with zero runtime overhead or external network calls.
  - Commented out `com.android.billingclient.api.ProxyBillingActivity` in `AndroidManifest.xml` to avoid dangling manifest merger entries without billing libraries.

## [8.17.27] - 2026-10-28
### Chore & Fix
- **Dependency Upgrades Across 65+ Packages:**
  - Upgraded Dynamic Color (`dynamic_color: ^1.9.0`), Firebase Core (`firebase_core: ^3.15.2`), Firebase Crashlytics (`firebase_crashlytics: ^4.3.10`), Cloud Firestore (`cloud_firestore: ^5.6.12`), Firebase Remote Config (`firebase_remote_config: ^5.5.0`), SharedPreferences (`shared_preferences: ^2.5.6`), In-App Review (`in_app_review: ^2.0.12`), URL Launcher (`url_launcher: ^6.3.3`), Connectivity (`connectivity_plus: ^7.3.2`), and linter dependencies (`custom_lint: ^0.7.6`, `riverpod_lint: ^2.6.5`).
- **History Record In-Place Update Scope Guard:**
  - In `history_provider.dart` (`addRemovalRecord`), scoped the 30-minute in-place session update specifically to prior selection drafts (`last.method == 'selected'`), ensuring separate completed removal runs never overwrite prior removal logs.
- **Test Suite Hardening:**
  - Hardened unit tests in `removal_test.dart` with `TestWidgetsFlutterBinding.ensureInitialized()` and `SharedPrefsHelper.init()` across all mock preferences runs.

## [8.17.26] - 2026-10-26
### Feat
- **Preserve Selected Apps in History (Never Lose Selection on Exit):**
  - When opening the Review & Remove (`AnalyseScreen`) screen from Home, automatically saves the curated app selection in History (`addSelectionRecord`) before clearing home selection.
  - Ensures users who leave the screen without completing a removal (or who get interrupted) can reopen History Tab 1 anytime and find their selected apps marked as "Ready to remove", ready to review and delete with a single tap.
  - When a removal is executed, updates the session record in-place (`addRemovalRecord`), preventing duplicate history rows.
  - Added localized status label `historyReadyToRemove` across all 10 supported languages (`en`, `de`, `es`, `fr`, `hi`, `ja`, `pt`, `ru`, `ta`, `zh`).
- **Comprehensive Device Responsiveness for Warning Dialog & Settings:**
  - Added max-width constraints (520dp) for tablet and desktop viewports in `showNonRecommendedWarningDialog`.
  - Added dynamic list height adaptation (`screenHeight < 600 ? 95.0 : 160.0`) preventing dialog overflow in compact heights and landscape orientation.
  - Enhanced `AlertDialog` layout with adaptive `insetPadding` (16dp), `actionsOverflowDirection: VerticalDirection.down`, and `actionsOverflowButtonSpacing: 8` for narrow screens and long localized labels.
  - Guarded action button text with single-line truncation and ellipsis to prevent `RenderFlex` overflows on small devices.
  - Expanded `_SettingsSwitchTile` subtitle to `maxLines: 4` ensuring full readability under high system font scaling.

## [8.17.25] - 2026-10-26
### Feat
- **5-Second Countdown Lock on Non-Recommended App Warning:**
  - Added a 5-second mandatory countdown timer lock to the "I Understand the Risk, Proceed" button in `NonRecommendedWarningDialog`.
  - Disables the button with a countdown label (`(5s)`, `(4s)`...) and timer icon until the countdown concludes, preventing impulsive confirmation when removing potentially dangerous packages.
- **"Don't Show This Again" Checkbox for Risky App Warning:**
  - Added a checkbox to `NonRecommendedWarningDialog` allowing users to suppress future warnings when selecting non-recommended apps once they feel confident.
  - Persisted user preference using `SharedPrefsHelper.isNonRecommendedWarningDismissedPrefProvider`.
- **Settings Toggle & Safety Warning State Reset:**
  - Added `_SettingsSwitchTile` ("Warn on non-recommended apps") under *Settings > About & Support*, allowing users to inspect and toggle the warning on or off at will.
  - Added a "Reset safety warnings" tile in Settings that surfaces whenever any safety warning has been dismissed, allowing one-tap restoration of all protection prompts with confirmation feedback.
  - Fully translated across all 10 supported languages (`en`, `de`, `es`, `fr`, `hi`, `ja`, `pt`, `ru`, `ta`, `zh`).

## [8.17.24] - 2026-10-26
### Feat
- **Scroll Prompt & Startup Dismiss Checkbox on Warning Sheet:**
  - Added an interactive scroll indicator ("Scroll down for more tips") with downward chevron that informs users of additional guidelines and smoothly scrolls to the bottom on tap.
  - Added "Don't show this warning on startup" checkbox with subtext clarifying users can revisit the safety sheet anytime under *Settings > Safety tips*.
  - Persisted startup dismissal in `SharedPrefsHelper.isWarningDismissedPrefProvider`, bypassing automatic prompt on subsequent launches while preserving instant access from Settings.
- **Non-Recommended App Selection Protection Dialog:**
  - Added upfront risk gate in `_openReview`: if any selected package belongs outside the *Recommended* category (mixed or purely non-recommended/unsafe/advanced/unknown), displays a Material 3 warning dialog before any ads or review actions.
  - Displays selected non-recommended package names alongside their UAD risk badges (`RiskChip`), requiring explicit acknowledgment ("I Understand the Risk, Proceed") and cleanly aborting without ads if cancelled.
  - Sized content with bounded horizontal constraints and direct actions in `AlertDialog` to eliminate `RenderIntrinsicWidth` / flex assertion exceptions during dialog presentation.
- **First-Time App Removal Interstitial Ad Gating:**
  - Aligned interstitial ad behavior with app open ad rules: completely skips the interstitial ad the first time a user deletes an app (`hasDeletedAppOnce`), providing a frictionless initial debloating experience.
  - Tracks first removal completion in `SharedPrefsHelper.markAppDeletedOnce()` upon successful batch removal in `analyse_provider.dart` and on loading existing history.

## [8.17.23] - 2026-10-26
### Feat
- **Redesigned Apple-Style Safety Warning Sheet & Open-Source UAD Live Overrides Notice:**
  - Modernized `InitialWarningWidget` into an Apple-style, Material 3 compliant safety sheet with themed squircle icon containers, clear visual hierarchy, and an explicit "I Understand" acknowledgment button.
  - Added new transparent communication regarding debloat list sourcing: clarifies that the app uses the community open-source Universal Android Debloater (UAD) list as a foundation and continuously delivers live safety overrides whenever device or ROM-specific issues arise.
  - Introduced rich micro-icon badge pills across all warning categories:
    - *Connectivity*: Micro-badges for Mobile Data, Wi-Fi, Bluetooth, Hotspot, and Location.
    - *Backup*: Micro-badges for Chats, Media & Files, and Accounts.
    - *Open Source*: Micro-badges for Open-Source UAD and Live Overrides.
    - *Debloat Selectively*: Micro-badge for Recommended First.
  - Replaced shouting all-caps text with clear, user-friendly copy and full localization support across all 10 supported app locales (`en`, `de`, `es`, `fr`, `hi`, `ja`, `pt`, `ru`, `ta`, `zh`).
  - Replaced harsh error container boxes with theme-aware `surfaceContainerLow` cards and Material 3 design tokens.

## [8.17.22] - 2026-10-26
### Fixed
- **Comprehensive Riverpod Ref & StateNotifier Mounted Hardening Across Codebase:**
  - Audited and verified all project files using static analysis tools.
  - Guarded state mutations with `if (!mounted) return;` across `StateNotifier` providers (`theme_provider.dart`, `locale_provider.dart`, `history_provider.dart`, `home_provider.dart`, `analyse_provider.dart`) following async operations (`getDynamicColors`, `SharedPreferences`, `DeviceApps.getInstalledApplications`, `ShizukuApi.pingBinder`) to prevent `Bad state: Cannot use "state" after the notifier was disposed.`.
  - Hardened purchase flows by pre-capturing notifiers before asynchronous calls and guarding `.state` updates with `.mounted`.
  - Refactored `history_screen.dart` and `language_screen.dart` to remove `ref.read` from `build()`, dispatching directly from event callbacks.

## [8.17.21] - 2026-10-26
### Fixed
- **Disposed Riverpod Widget Ref Crashes in Onboarding & Review Screens:**
  - Resolved fatal `Bad state: Cannot use "ref" after the widget was disposed.` crash (Crashlytics issue `207eab5a4e70d2dc254abd59e5a94816`) in `_OnboardingPageState2.build.<fn>` (`onboarding.dart`) by capturing the `isOnBoardingCompletedPrefProvider` notifier synchronously before `await Future.delayed(...)` and adding re-entrancy navigation guards to prevent multiple triggers.
  - Resolved fatal `Bad state: Cannot use "ref" after the widget was disposed.` crash (Crashlytics issue `6493916d547748fe4670f98eefd612dd`) in `_AppCategoryListViewState._openReview` (`home_screen.dart`) by adding an upfront mounted check and capturing `selectionProvider.notifier` before interstitial ad display, preventing unmounted ref invocation in completion callback.
  - Hardened asynchronous `ref.read` invocations in `home_screen.dart` (`initialLoad`, `performMagic`, manual refresh), `notification_screen.dart` post-frame callback, and `analyse_screen.dart` (`_remove`, `_restore`, `_undo`) by pre-capturing notifiers and verifying mounted status.

## [8.17.19] - 2026-10-23
### Added
- **Multi-language Localized Release Notes:**
  - Added localized release notes for all 10 supported app locales (`en-US`, `de-DE`, `es-ES`, `es-419`, `fr-FR`, `hi-IN`, `ja-JP`, `pt-BR`, `pt-PT`, `ru-RU`, `ta-IN`, `zh-CN`).

## [8.17.18] - 2026-10-23
### Fixed
- **Disposed Riverpod Widget Ref Fatal Crash in App Restoration:**
  - Resolved fatal `Bad state: Cannot use "ref" after the widget was disposed.` crash (Crashlytics issue `23fbd11649b300934de8369f72138844`) in `_restoreSelected` and `_restoreSingle` within `home_screen.dart`.
  - Safely captured `systemAppsNotifier` and `selectionNotifier` before asynchronous execution so background app list refresh and selection clearance complete reliably without accessing the disposed widget's `ref` getter if the user navigated away.
  - Proactively fortified `history_screen.dart` (`_refreshHome`, `_restoreSelected`, `_restorePackage`), `app_details_sheet.dart` (`_runAction`), `settings_screen.dart` (`performMagic`), and `about_screen.dart` against accessing `ref` or presentation UI after widget disposal.

## [8.17.17] - 2026-10-22
### Fixed
- **Unmounted State Null Check Operator Crash in Batch Restore:**
  - Resolved `Null check operator used on a null value` in `_restoreSelected` (`home_screen.dart` and `history_screen.dart`) caused by calling `context.mounted` on unmounted `State` instances when the user navigates away mid-restore.
  - Added early exit `if (!mounted) break` in restore loops and switched to safe `mounted ? context : null`.
  - Refactored delayed timers across onboarding and settings to proper `async`/`await` with mounted guards.
- **Remote Config Real-time Update Stream Error:**
  - Added `onError` listener to `_config.onConfigUpdated.listen` in `remote_config.dart` to prevent transient network disconnects from raising unhandled `PlatformException`s to `PlatformDispatcher.onError`.
- **False Crashlytics Issue from UAD Background Sync:**
  - Demoted offline/timeout network errors in `uad_api.dart:syncWithCloud` from `_log.e` to `_log.w`, eliminating false-positive non-fatal error reports in Crashlytics.
- **Duplicate Uncaught Crash Reporting:**
  - Guarded `AppLogger.e` from re-triggering `errorReporter` when tagged `'Uncaught'`, preventing unhandled fatal Flutter crashes from being logged twice as both non-fatal and fatal events.

## [8.17.16] - 2026-10-20
### Fixed
- **Deprecated Android Embedding Application API:**
  - Migrated `DebloaterApplication.java` from extending deprecated `io.flutter.app.FlutterApplication` (v1 embedding legacy class) to extending standard `android.app.Application`, completely resolving the javac deprecation warning.

## [8.17.15] - 2026-10-20
### Fixed
- **Native Crashlytics Compilation Error:**
  - Resolved `cannot find symbol: class FirebaseCrashlytics` javac compilation error in `DebloaterApplication.java` by using reflection to invoke `recordException()`, avoiding compile-time native dependency requirements in `:app`.

## [8.17.14] - 2026-10-20
### Fixed
- **ShizukuRemoteProcess NullPointerException Crash:**
  - Resolved fatal `NullPointerException` thrown in `rikka.shizuku.ShizukuRemoteProcess.destroy()` during `ShizukuShell.execCommands()` cleanup when a process completes or the remote binder disconnects before process destruction.
  - Added safe process destruction and background worker exception protection in `Shizuku-Plugin` (v1.3.1).
  - Hardened native uncaught exception handling in `DebloaterApplication` to catch and safely suppress orphaned `ShizukuRemoteProcess` and `ShizukuShell` NPEs on background worker threads.

## [8.17.13] - 2026-10-18
### Added
- **Privacy Policy Update & In-App Access:**
  - Published comprehensive [PRIVACY_POLICY.md](PRIVACY_POLICY.md) confirming zero collection of personal identifiable information (PII).
  - Added dedicated Privacy Policy navigation tile in Settings screen under Help & Support.
  - Added Privacy Policy info section to About screen.
  - Defined `privacyPolicyUrl` pointing to the repository's public documentation.

## [8.17.12] - 2026-10-18
### Added
- **Production Failure Diagnostics & Telemetry (Firebase Crashlytics):**
  - **App Removal & Restore Failure Tracking:** Instrumented `RemovalService.remove`, `restore`, and `clearData` to log non-fatal Crashlytics errors (`RemovalFailureException`) capturing exact failure codes (e.g. `DELETE_FAILED_INTERNAL_ERROR`, `DELETE_FAILED_DEVICE_POLICY_MANAGER`, permission denials) with package names and device context.
  - **Shizuku Lifecycle & Funnel Tracking:** Tracked Shizuku readiness status on startup and resume, dialog appearances, action button interactions (open Shizuku, grant permission, install guide), permission request results, and blocked privileged commands.
  - **App List Timeout Protection & Retry State:** Added a 15-second timeout on system app querying to eliminate infinite loading spinners, with non-fatal Crashlytics exception logging and an interactive "Retry" error state on Home.
  - **Batch Removal Telemetry:** Logged batch completion stats (total, success count, failure count) in `AnalyseProvider`.

## [8.17.11] - 2026-10-18
### Changed
- **Default Safety Overrides Fallback URL:**
  - Configured `defaultUadOverridesUrl` to point to the official hosted raw GitHub safety overrides repository (`https://raw.githubusercontent.com/santhosh-D-subramani/Debloater/refs/heads/main/uad_overrides.json`), ensuring fail-safe protection for Transsion and framework packages even before or without Firebase Remote Config updates.

## [8.17.10] - 2026-10-18
### Added
- **Deprecation Notice in History Tab:**
  - Added an informative, Material 3 styled notice banner at the top of the History tab informing users that the section might be removed in a future update now that uninstalled apps can be managed and restored directly via the "Uninstalled" filter on the Home screen.
  - Added a one-tap "Try Home Filter" action that switches to the Home screen and immediately activates the "Uninstalled" filter.
  - Provided a close action button (`X`) to dismiss the banner, persisted across app sessions via `isHistoryNoticeDismissedPrefProvider`.

## [8.17.9] - 2026-10-18
### Added
- **Home Screen AppBar Title Shows Installed + Uninstalled Count:**
  - Updated the Home screen AppBar title to display total installed apps alongside uninstalled apps count (e.g. `Apps: n + n uninstalled apps`), giving users instant visibility into their device's debloated state directly from the header.
  - Automatically handles zero uninstalled apps gracefully by displaying `Apps: n`.
  - Added localized string `homeScreenAppsWithUninstalled` across supported languages.

## [8.17.8] - 2026-10-18
### Added
- **Uninstalled Apps Filter & In-Place Restore on Home Screen:**
  - Added an "Uninstalled" filter pill to the Home apps list, seamlessly surfacing previously uninstalled system packages without needing to navigate to History.
  - Added in-place single-tap Restore action directly on uninstalled app cards.
  - Added batch restore support via the Home selection bottom app bar ("Restore Selected" and "Select All") when viewing uninstalled apps.
  - Supported app restoration and uninstalled state indicators directly inside the App Details sheet.
  - Added automatic filter fallback to "All" when all uninstalled packages are restored.

## [8.17.7] - 2026-10-18
### Added
- **Debloat List Source Dialog Upgrade (Active Source Card, Copy & Reachability Probe):**
  - Upgraded the Debloat List Source dialog in Settings with an "Active Source" card showing the exact URL currently used to load recommendations.
  - Added a one-tap copy button with clipboard feedback to copy the active URL.
  - Implemented real-time reachability probing (`UadApi.checkUrlAccessibility`) using lightweight HTTP HEAD requests (with fallback to GET), displaying an live accessibility indicator (Online & Accessible with HTTP status, or Unreachable with reason).
  - Included a re-check refresh button to re-test the active endpoint status on demand.

## [8.17.6] - 2026-10-18
### Added
- **Official GitHub URL Placeholder & Safety Overrides Toggle:**
  - Added official UAD GitHub raw URL as the placeholder text and one-tap insert action in the Debloat List Source dialog.
  - Added an in-dialog notice explaining that device and vendor-specific safety overrides are applied on top of the list to protect critical packages from bootloops.
  - Added an "Apply App Safety Overrides" toggle switch allowing users to opt out of custom safety rules if they desire 100% untouched raw upstream definitions.
  - Wired `UadApi.applyOverridesKey` to dynamically bypass custom cloud/community overrides when disabled by the user.

## [8.17.5] - 2026-10-17
### Changed
- **Direct GitHub Raw UAD Source & Unified 1-Day Sync Cadence:**
  - Updated `defaultUadApiUrl` to point directly to the official upstream UAD-ng GitHub raw URL (`Universal-Debloater-Alliance/universal-android-debloater-next-generation`), eliminating worker and server hosting overhead.
  - Set Remote Config `minimumFetchInterval` to 1 day (`const Duration(days: 1)`) to avoid excess Firebase reads and prevent unexpected project billing.
  - Simplified `UadApi.syncWithCloud` background sync to a 1-day interval (`24 * 60 * 60 * 1000` ms), keeping the sync logic clean, predictable, and aligned with daily Remote Config checks.

## [8.17.4] - 2026-10-17
### Added
- **User-Configurable Debloat List Source (Custom URL Fail-Safe):**
  - Added a "Debloat List Source" setting in General Settings allowing users to supply their own raw JSON URL for debloat definitions.
  - Implemented real-time URL download validation (verifying HTTPS format, valid JSON, and minimum 100 parsed debloat definitions) with immediate cache persistence.
  - Included a one-tap "Reset to Default" action to restore the bundled/cloud-synced debloat database.
- **Flexible UAD Format Support for Custom Overrides:**
  - Extended `UadApi.parseOverrides` to parse official upstream UAD-ng map format (`{"package": {"removal": "...", "list": "..."}}`), official UAD array format (`[{"id": "package", "removal": "..."}]`), and simplified key-value format (`{"package": "removal"}`).
- **7-Day Cost-Saving Cache Duration:**
  - Increased Firebase Remote Config `minimumFetchInterval` from 12 hours to 7 days (`Duration(days: 7)`), reducing Firebase project reads and network bandwidth.
  - Set UAD cloud sync polling interval to 7 days (`7 * 24 * 60 * 60 * 1000 ms`), cutting background API overhead while preserving instant manual refreshes via custom URL configuration.

### Changed
- **Decoupled Package Classifications from Hardcoded Dart Code:**
  - Removed in-code hardcoded `safetyOverrides` map from `UadApi.dart`. All safety classifications, Transsion-specific risk corrections, and vendor adjustments are now fully driven by Remote Config / GitHub overrides (`uad_overrides_url`) or custom list URLs, ensuring full dynamic remote control without requiring app store updates.

## [8.17.3] - 2026-10-17
### Added
- **Upstream UAD-ng Database Integration & Extensible Overrides Engine.**
  - Upgraded bundled debloat database (`assets/uad_lists.json`) from 2,401 entries to 5,385 entries synced directly from the official upstream UAD Next Generation repository.
  - Enhanced `UadApi.parseList` to support both legacy JSON arrays and official upstream UAD-ng JSON maps (`package -> metadata`).
  - Added built-in fail-safe `safetyOverrides` to permanently reclassify critical Transsion (itel / Tecno / Infinix) and Android system framework packages (`com.transsion.phonemaster`, `com.transsion.phonemanager`, `com.transsion.batterylab`, `android.auto_generated_rro__`, `android.auto_generated_vendor_`) from `Recommended` to `Unsafe` to eliminate bootloops on Android 14 (such as reported on itel City 100).
  - Added custom override and append layer via `UadApi.applyOverrides` with support for remote sync from cloud/GitHub endpoints configured via Remote Config (`uad_overrides_url`).
  - Added downgrade protection in `UadApi.syncWithCloud` to prevent smaller/stale cloud payloads from replacing richer local/bundled debloat lists.

## [8.17.2] - 2026-10-17
### Fixed
- **Fatal Crash: `IllegalStateException: Reply already submitted` in `ShizukuApiPlugin$requestPermissionAsync$1.onRequestPermissionResult`.**
  - Added an uncaught exception handler filter in `DebloaterApplication.java` to catch and suppress duplicate method channel replies (`Reply already submitted`) emitted during asynchronous Shizuku permission request callbacks on Android's main looper.
  - Added re-entrancy lock `_isRequestingShizukuPermission` in `Utils.requestShizukuPermission()` to eliminate concurrent permission request invocations from Dart.
- **Removed synthetic error in `_registerWithConsoleOnce` (`FirebaseHelper`).**
  - Replaced `FirebaseCrashlytics.instance.recordError` with a non-error breadcrumb log (`FirebaseCrashlytics.instance.log`). The synthetic error previously artificially marked 255+ users as impacted, dropping crash-free user percentage in Crashlytics console to ~55%.
- **Corrected Firebase App ID configuration.**
  - Aligned Android `appId` in `lib/firebase_options.dart` and `firebase.json` with the active package `com.santhoshDsubramani.debloater`.

## [8.17.1] - 2026-10-17
### Fixed
- **Fatal Crash: `Bad state: RenderBox was not laid out: RenderConstrainedBox` during Hero transitions (`_HeroFlightManifest._boundingBoxFor`).**
  - Resolved a long-standing Crashlytics crash occurring during screen transitions and tab navigation between screens with Floating Action Buttons (`HomeScreen`, `HistoryScreen`, and `LogsScreen`).
  - Set `heroTag: null` on all `FloatingActionButton`s (`FloatingActionButton`, `FloatingActionButton.extended`, `FloatingActionButton.small`) across the application to prevent Flutter's `HeroController` from creating default Hero animations between disparate FABs whose render boxes were not laid out yet.
  - Added a defensive safety guard in `FlutterError.onError` (`firebase.dart`) to demote any transient Hero flight layout calculation exceptions (`RenderBox was not laid out` in `_HeroFlightManifest` / `HeroController`) to non-fatal, preventing session abortion.

## [8.16.2] - 2026-10-15
### Fixed
- **Hardened WebView availability detection and ad suppression (`MissingWebViewPackageException`).**
  - Resolved race condition where `WebViewChecker.isAvailable` defaulted to `true` on cold start before background checks completed, triggering premature `FlutterBannerAd.load` calls on the main thread and `MobileAds.initialize` on worker threads.
  - Made `WebViewChecker.isAvailable` fail-safe (defaulting to `false`) until explicit probe verification completes.
  - Probed WebView availability before `runApp()` in `main()` using both `WebView.getCurrentWebViewPackage()` (API 26+) and `WebSettings.getDefaultUserAgent(context)` in `MainActivity`, which matches the exact call path in Google Mobile Ads SDK.
  - Added method channel hook `reinstallExceptionHandler` to ensure `DebloaterApplication`'s safe uncaught exception handler wraps over Firebase Crashlytics after Crashlytics initialization.
  - Short-circuited `BannerAdHelper.build()` when WebView is unavailable, bypassing Remote Config access and provider watches.
  - Added defensive guards and exception handling to `ConsentManager`, `AdHelper`, and `AppOpenAdManager`.

## [8.16.1] - 2026-10-15
### Fixed
- **Fatal crash when Android System WebView is disabled or missing (`MissingWebViewPackageException`).** On devices where the user debloated/disabled Android System WebView or Chrome (or while WebView is updating via Google Play), Google Mobile Ads crashed the app during SDK initialization (`MobileAds.initialize` on a background thread) and banner loading (`FlutterBannerAd.load`). Added a native `isWebViewAvailable` probe using `CookieManager.getInstance()` and a `WebViewChecker` utility: all ad SDK initializations, consent forms, banner ads, and interstitial precaching are safely skipped if WebView is unavailable. Added an uncaught exception handler in a custom `DebloaterApplication` class to safely swallow background-thread WebView provider crashes.
- **`ProxyBillingActivity` NullPointerException crash on `getIntentSender()`.** Closed an Android crash where Google Play Billing's internal `ProxyBillingActivity` was invoked with null intent extras (by external crawlers, automated test scanners, or rapid concurrent button taps). Explicitly declared `ProxyBillingActivity` as `android:exported="false"` in `AndroidManifest.xml` with `tools:replace="android:exported"`, added button debouncing and re-entrancy protection across `Paywall`, `HomeScreen`, and `SettingsScreen`, and installed native exception safety in `DebloaterApplication`.

## [8.16.0] - 2026-09-26
### Added
- **Tablet and large-screen layout.** On screens 600dp and wider (tablets, foldables, landscape phones, desktop windows) the bottom navigation bar becomes a navigation rail on the side, and the Home app list becomes a grid of phone-width cards (1 to 4 columns, depending on width; cards in a row line up). At 840dp and wider (landscape tablets) the filter pills move into a side pane that lists every category with its count, so the grid gets the full height: a 1066x622dp landscape tablet now shows about 10 apps at once instead of 2. Phones (under 600dp) are unchanged.

### Changed
- **Smaller banner ads on wide screens.** The banner was requested at the full screen width, and an anchored adaptive banner grows with its width: on a landscape tablet it came out ~84dp tall (the 15%-of-screen cap), drawn over the app list with black bars beside a smaller creative. On screens 600dp and wider it is now requested at 320dp (the standard 320x50 banner) and centered on a strip of the page background; on landscape tablets it sits at the foot of the filter pane instead of over the list. Phones keep their full-width banner. The banner is also sized to the space it is given rather than to the whole screen, and is no longer created after its widget is gone.
- Restore (History) and Review & Remove use a centered 752dp column on wide screens, like Settings, instead of stretching cards edge to edge. The Home selection bar is capped at 560dp wide.
- On wide screens the Home tour's Restore step points at the rail, with its text beside it.

## [8.15.6] - 2026-09-26
### Changed
- **Switched the app-listing plugin to `device_apps_ng` 3.0.2 from pub.dev**, replacing the `device_apps` git dependency on the fork's `master` (which was pinned by the lockfile to a pre-3.0 commit). `device_apps_ng` is the maintained fork of the plugin, published under a new name because `device_apps` on pub.dev belongs to another publisher. Only the dependency and the `package:device_apps_ng/device_apps_ng.dart` imports changed; every API the app uses (`getInstalledApplications`, `getApp`, `isAppInstalled`, `openApp`, `openAppSettings`, `ApplicationWithIcon.icon`) is unchanged. What the app gets from it:
  - App listing reads apps in parallel and no longer calls the package manager once per app for launcher checks.
  - No deprecated Android PackageManager API left (Android 13+ flag overloads, long version codes, receiver export flags).
  - Fixes for crashes on icons without an intrinsic size and on package broadcasts without extras.
  - Pinned to a published version instead of a moving branch, so release builds are reproducible.

## [8.15.5] - 2026-09-24
### Fixed
- **Crash on Android 7.x when granting Shizuku permission** (Play Console: `UnsupportedOperationException` at `CopyOnWriteArrayList$CowIterator.remove` ← `Shizuku.removeRequestPermissionResultListener` ← `ShizukuApiPlugin.kt:100`, reported on a Huawei P9 / SDK 24 together with a "the app won't open, the ball just spins" review). After the Shizuku permission dialog was answered, the plugin removed its listener, and Shizuku does that removal with `removeIf()` on a `CopyOnWriteArrayList`, which Android 7's libcore doesn't support. Still present in Shizuku API 13.1.5, so upgrading Shizuku isn't enough. Fixed in `shizuku_api` 1.2.4, which adds one permission listener, once, and never removes it. The app now depends on `^1.2.4`, through a temporary `dependency_overrides` path to `../Shizuku-Plugin` until 1.2.4 is published.

## [8.15.4] - 2026-09-22
### Fixed
- **Google Play Billing Library warning.** Play Console flagged the app for still using Billing Library 7.1.1 and requiring 8.0.0+. Upgraded `purchases_flutter`/`purchases_ui_flutter` from 8.11.0 to 10.13.1 (RevenueCat SDK v9+ bundles Billing Library 8). Updated `Paywall._purchasePackage` off the deprecated `Purchases.purchasePackage` (which used to return `CustomerInfo` directly) to `Purchases.purchase(PurchaseParams.package(...))`, which now returns a `PurchaseResult` wrapping `customerInfo`.
  - Note: Billing Library 8 removed the workaround for restoring already-*consumed* one-time products. This app's lifetime/tip packages should be fine as long as they're configured as non-consumable in the RevenueCat dashboard — double check that before the next release if tip restoration ever comes up.
- **Play Store versionCode was silently decoupled from pubspec.yaml.** The `faab` shell alias used for release builds passes `--build-number="$(git rev-list --count HEAD)"`, which overrides pubspec's own build number entirely — that's how a stale local `+20` produced an uploaded versionCode of 101. Synced pubspec.yaml's build number to `+101` to match the last-uploaded reality; going forward each new commit on `master` naturally advances it (this commit → 102), since `faab` still derives the number from commit count, not from pubspec.

## [8.15.3] - 2026-09-22
### Fixed
- **Release AAB build was broken.** `android/key.properties` had `storeFile= /upload-keystore.jks` (a leading `/`), which Gradle resolved as an absolute path from the filesystem root instead of the actual keystore at `android/app/upload-keystore.jks`, failing `:app:validateSigningRelease`. Changed to a relative path.
- **`flutter clean` failing with "Directory not empty".** Not a code fix, but noting the cause for future sessions: the project lives on a FUSE-mounted volume (`/mnt/storage`), where a leftover live Gradle daemon holding lint-cache files open would block deletion of `build/`. Stop the daemon (`./android/gradlew -p android --stop`) before `flutter clean` if this recurs.

## [8.15.2] - 2026-09-22
### Fixed
- **Duplicate History entries.** Removing apps twice in a row (a double tap, or the "Review & Remove" screen being opened again for the same selection) could re-run the `pm` command on apps already removed and write a second, identical entry to History. `RemovalSessionNotifier.remove` now drops any app that's already in the state the chosen method would leave it in before starting a run, so a repeat call for the same apps is a silent no-op. Covered by new unit tests (`test/removal_session_test.dart`).
- The Home selection bar's "Review & Remove" button is now guarded against being triggered twice before the first tap finishes opening the screen (e.g. while the interstitial ad is still loading), which could push two Review screens for the same selection.

## [8.15.1] - 2026-09-22
### Fixed
- The selection bar no longer squeezes "N selected" into one letter per line on phones (under ~420dp): the icon buttons tighten and the Review & Remove button drops its icon.

### Added
- `--dart-define=HIDE_ADS=true` turns every ad off locally, so store and docs screenshots don't show "Test Ad" banners.
- Fresh Play Store assets in `Screenshots/playstore/` (phone 1080x1920, 7-inch 1200x1920, 10-inch 1600x2560, feature graphic 1024x500) captured from the current UI.

## [8.15.0] - 2026-09-22
Brings the useful parts of the older Debloater branch (`new-modification`) onto the current app, keeping the current Review & Remove design and `RemovalService`.

### Added
- **App details sheet.** An info icon on every Home row opens version, status, install/update dates, paths and the risk category, with App info, Launch, **Remove...** (opens the normal Review & Remove flow), **Enable** (for disabled apps) and **Clear data** (`pm clear`, confirmed first).
- **Announcements.** A bell with an unread badge appears on Home while a message is live. Publish it with the Remote Config keys `notification_show`, `notification_id`, `notification_title`, `notification_body`, `notification_importance` (low/medium/high) and optional `notification_expiry` (ISO-8601). A new `notification_id` shows it again to people who read the old one.
- **Logs screen** (Settings > View Logs, release builds too): level filter, search, copy/share of the full diagnostic report, clear. Startup, Remote Config, RevenueCat, UAD sync and uncaught errors are logged (tokens/keys/passwords are redacted).
- **Proper tutorial.** A 4-step illustrated walkthrough built from the app's own widgets, plus an interactive tour of the real Home screen (search, selecting an app, Restore tab) and a one-time hint on Review & Remove. First run only; replay it from Settings > Interactive Tutorial.
- **Remote Config kill switch `revenuecat_disabled`** (ships as `true`). While on, RevenueCat is never configured or contacted, premium/paywall/Manage Subscriptions UI is hidden, and everyone is treated as free (ads keep working). Publish `revenuecat_disabled = false` when the Debloater RevenueCat project is ready; no app update needed.
- Paywall with a Lifetime option and support tips, and Manage Subscriptions (RevenueCat Customer Center).

### Changed
- New AdMob app ID and ad unit IDs for the Debloater listing; interstitials never wait on an unloaded ad and always let the action continue.
- Faster startup: Remote Config defaults are always set (even offline) and its fetch runs in the background with a 5s timeout; ads and RevenueCat start after the first frame.
- Firebase App Check uses Play Integrity in release builds; Crashlytics is off in debug and sends its console-registration event once per install.
- 55 strings ported into all 10 languages (43 of them turned out to be unused and were removed again); some warning texts now say "disable/modify" instead of "delete".

### Fixed
- The Play update check no longer throws an uncaught error when the store listing doesn't exist yet or the device is offline.
- The log redactor no longer garbles `Authorization: Bearer ...` lines.
- The first-run tutorial no longer overflows on small screens.

### Removed
- The four outdated tutorial screenshots and the unused `logger` package approach (the log buffer is built in).

## [8.14.2] - 2026-09-21
### Changed
- The Android package ID (`applicationId` and `namespace`) is now `com.santhoshDsubramani.debloater`, matching the new Play Store listing. `MainActivity` moved to the new package, `google-services.json` now includes the Debloater Firebase client, and the in-app update check looks up the new listing. This installs as a separate app from the old System App Remover build.

## [8.14.1] - 2026-09-21
### Changed
- The app is now named **Debloater** (formerly System App Remover): the launcher label, the in-app title on the splash, onboarding and paywall screens (all 10 languages), and the diagnostic report header. The package ID and the Play Store update check are unchanged.

## [8.14.0] - 2026-09-20
### Added
- Home marks apps that are disabled (`pm disable-user`) with a **Disabled** chip next to their risk chip. This reads each app's live `enabled` flag, so it also catches apps disabled outside this app.
- A **Disabled** filter pill (right after All, with a count) that appears only while at least one app is disabled and disappears again once none are. It is a view of its own: selecting it clears the other pills, and selecting a risk pill leaves it. Search and the source filter still apply inside it.
- On the Review screen's Removed tab, a disabled app now has an **Uninstall** button as well as Restore, so an app you disabled earlier can be removed for good (it was restore-only, and selecting an already-disabled app from Home landed there with no way to uninstall it).
### Changed
- The "N safe to remove" line no longer counts apps that are already disabled.
- The Home list's search / risk / source / sort logic moved into one tested function (`filterAndSortApps`); tests added for it, including the Disabled view.

## [8.13.1] - 2026-09-20
### Changed
- The UAD list now defaults to the Cloudflare Worker's permanent `workers.dev` address (the `api.systemappremover.site` custom domain expired). Firebase Remote Config `uad_api_url` still overrides it without an app update.
### Added
- Remote kill switch: set Remote Config `uad_sync_disabled` to `true` to stop all installs downloading the list; the cached/bundled list keeps working.
- Cloud payloads over 5 MB are ignored (the real list is ~180 KB).
- Tests for the cloud sync (valid list cached; HTML 200, too-small, oversized, non-https and 500 responses rejected; kill switch honoured). `UadApi` takes an injectable HTTP client / URL / kill-switch source for this.

## [8.13.0] - 2026-09-20
### Added
- Home **Filter & sort** sheet (tune button in the app bar, badged while active): filter by source list (Manufacturer / Google / Android / Carrier / Other / Unreviewed) - the data was already in the UAD list but unused - and sort by name or safest first. Reset restores the defaults.
- **Unknown** filter pill for apps that aren't in the UAD list. They previously vanished under every filter except All.
- **Select all shown** in the selection bar (skips apps that can't be uninstalled).
- Pull-to-refresh on the Home app list, and an empty state when no app matches the search/filters.
### Changed
- The app list is now sorted A-Z by default.
- The update prompt and the back-to-top tooltip are localized instead of hard-coded English.
### Fixed
- The removal-category and source lookups are built once when the UAD list loads (`uadRemovalMapProvider` / `uadSourceMapProvider`) instead of rebuilding a 2,400-entry map on every rebuild.
### Added (tests)
- Tests for the filter/sort helpers, the lookup providers and the Filter & sort sheet.

## [8.12.0] - 2026-09-20
### Changed
- Start-up prompts no longer stack. Home now runs them one at a time, in order: on the very first launch the walkthrough and then the safety warning (nothing else); on later launches the weekly update check and the ad-block check. The safety warning is shown once instead of on every cold start, and is always available from Settings > Safety tips. Nothing runs from `build()` any more; the ad-block check also runs when the app is resumed (still at most every 5 minutes).
- Home shows a quiet banner while Shizuku isn't ready (not installed / not running / permission missing); one tap opens the same guided setup sheet, and it re-checks when you return to the app. It never blocks anything.
- Settings > About & Support gains **How it works** (replays the walkthrough), **Safety tips**, and **Copy diagnostic info**.
### Added
- Copy diagnostic info: a plain-text report (app version, device/Android version, Shizuku state, UAD list size, recent removal/restore events) for bug reports from release builds, where there are no logs. It contains no app list or personal data; events live only in memory.
- `device_info_plus` as a direct dependency (was already in the lockfile transitively).
### Fixed
- Finishing the first-launch walkthrough pushed a second Home screen on top of the first (running every start-up prompt twice); it now just closes.
- The Shizuku readiness check (installed / running / permitted) is one shared function instead of being duplicated.
### Removed
- Dead commented-out code in `Utils`.

## [8.11.0] - 2026-09-20
### Changed
- **Review & Remove** replaces the Analyse screen. It shows the apps you picked with their risk tags, explains the three removal methods in plain words (Uninstall / Uninstall keeping data / Disable), and has one big "Remove N apps" button. Removal shows live progress, then a summary card with what was removed, what failed and why, and an **Undo** button.
- Tapping an app on Home now selects it (long-press still works); apps Android will not let anyone uninstall can't be selected.
- Removing apps marked Unsafe now asks for an explicit "I understand the risk" confirmation. A hint suggests Disable first when the selection includes Expert/Unsafe apps.
- History now records what was actually removed (with the method used and how many failed) instead of what was merely analysed, and every run is kept. Tapping an entry opens Review & Remove for those apps. It holds at most 200 runs.
- Risk tags (Recommended, Advanced, ...) are now localized on the app rows.
- The tutorial text describes the new flow. (Its screenshots still show the old screens and need retaking.)
### Fixed
- The Uninstall / Keep data / Disable dropdown did nothing - every removal ran a plain `pm uninstall`. The chosen method is now the one that runs.
- Removal success was judged by looking for lowercase `success`, but `pm` prints `Success`, and the UI moved apps to the "removed" list *before* the command ran and never reverted on failure. An app now moves only after the command confirms it, and failures show their reason (e.g. `DELETE_FAILED_DEVICE_POLICY_MANAGER`).
- If Shizuku isn't ready, a run now stops at the first app instead of retrying every remaining app, and says nothing was changed.
- Restoring an app that was disabled now also re-enables it.
- The Home list is refreshed after any removal or restore instead of staying stale until the refresh button is pressed.
- Opening the review screen a second time no longer shows leftovers from the previous session (its state was global).
- History no longer stores a base64 icon per app (they were empty and unused); stored history is rewritten without them on first launch.
- A removal that was the first thing to touch history could overwrite the stored history with just the new record; writes now wait for the initial load.
### Removed
- The string-based `checkInstalledApps` round trip and the unused `prefixCommandProvider` / `selectedPrefixProvider`.
### Added
- Tests for removal command building/parsing and the history store (`test/removal_test.dart`).

## [8.10.2] - 2026-09-20
### Fixed
- UAD list sync no longer trusts any HTTP 200: the response must parse as a UAD list (at least 100 valid entries) before it replaces the cached copy. Previously an expired/parked domain answering 200 with an HTML page was cached and wiped every risk label. A cache poisoned that way now self-heals from the bundled list.
### Changed
- The UAD list URL now comes from Firebase Remote Config (`uad_api_url`, must be `https`), so it can be pointed at a new host (e.g. a `*.workers.dev` / `*.pages.dev` address) without an app update. While it is empty the app just uses its bundled list.
- Malformed entries in the list are skipped instead of failing the whole list.
### Added
- Unit tests for UAD list parsing (`test/uad_api_test.dart`).

## [8.10.1] - 2026-09-20
### Changed
- First-launch Warning now opens as a 600dp-wide bottom sheet on wide screens (phones keep the Cupertino-style sheet). The sheet logic is a shared `showAdaptiveSheet()` helper, also used by the Paywall; the warning cards use a new `CustomListTile.horizontalPadding` override so they fill the sheet.

## [8.10.0] - 2026-09-20
### Changed
- Home app bar: the premium button is now the same cookie-shaped `primary` badge as the Settings premium card (new `PremiumIconButton`), replacing the amber circle.
- Paywall: on wide screens (>600px) it opens as a 600dp-wide bottom sheet (capped at 640dp tall, not dismissible by drag/barrier since a purchase may be in flight); phones keep the Cupertino-style sheet. All three entry points use the new `showPaywallSheet()`.
- Shared `ShapePainter` / `ExpressiveShape` widgets extracted for the expressive cookie shapes.
### Fixed
- Filled-button labels on Onboarding, Tutorial and Paywall rendered dark on the primary color (the label style overrode the button's foreground); they now use `onPrimary`.

## [8.9.0] - 2026-09-20
### Changed
- Redesigned the Settings "No Ads" premium card as a Material 3 Expressive hero card: a bold theme-driven `primary` surface (works with dynamic color and dark mode instead of a hardcoded gold gradient with glow shadows), a cookie-shaped badge, a large slowly-turning expressive cookie shape bleeding off the corner (static when the system's remove-animations setting is on), and a full-width inverted stadium Purchase button. New shared `PremiumCard` widget.
- `material_new_shapes` is now a direct dependency (it was already used transitively by the loader).

## [8.8.1] - 2026-09-20
### Fixed
- Home: added spacing between the category filter pills and the first app card, which were touching.

## [8.8.0] - 2026-09-20
### Changed
- Onboarding: feature rows are now tonal 28dp cards with rounded icon tiles; the CTAs are full-width 56dp `FilledButton`s.
- Paywall: benefits sit in a tonal card, the Continue button is a full-width 60dp `FilledButton`, and Restore purchases is a real `TextButton`.
- About: info cards use the tonal 28dp style (no outlines).
- First-launch Warning: items use the error container so they read as warnings.
- First-launch Tutorial: screenshots in a rounded tonal frame, an animated pill page indicator, and a `FilledButton` Next/Finish.
- Theme: sliders and progress indicators opt into the 2024 appearance (`year2023: false`) — gapped slider track with handle thumb, and progress with track gap + stop indicator.

## [8.7.0] - 2026-09-20
### Changed
- Settings: rebuilt the grouped lists as Material 3 Expressive segmented lists (tonal tiles with 28dp outer / 6dp inner corners and thin gaps, rounded-square icon chips); the banner, section headers and lists share one centered max width on wide screens.
- Display and Language sheets: tonal 28dp/20dp cards without outlines; the theme selector uses the new stadium segmented button style.
- Theme: added an expressive `SegmentedButton` theme (stadium shape, 44dp height).

## [8.6.0] - 2026-09-20
### Changed
- Redesigned the History and Analyse screens with Material 3 Expressive styling: a segmented pill tab bar, tonal rounded cards (selected rows highlight with the secondary container), rounded app-icon tiles, a pill count badge, tonal filled action buttons, stadium-shaped dropdown, and an illustrated empty state.
- `CustomListTile` now defaults to a tonal `surfaceContainer` fill with 20dp corners (previously a flat `primaryContainer`/`onSecondary` fill with 15dp corners), which restyles every screen that uses it.
- New shared widgets: `AppIconBox`, `ExpressiveEmptyState`, `PillTabBar`.
### Fixed
- Tonal surfaces (cards, pills, nav bar) were flat/invisible on devices using Material You dynamic color because `dynamic_color` doesn't provide the `surfaceContainer*` roles; they are now derived from the palette's surface and primary.

## [8.5.0] - 2026-09-20
### Added
- `AppLoader`: a single Material 3 Expressive morphing-shape loading indicator (via the `expressive_loading_indicator` package), now used for every loading state (Home list/app bar/icon placeholders, History and Analyse icon placeholders, Splash, Paywall processing overlay). Replaces the iOS-style `CupertinoActivityIndicator` and thin `CircularProgressIndicator` spinners.
- App-wide Material 3 Expressive component theme in `getTheme()`: 28dp rounded dialogs and bottom sheets on tonal surfaces, floating rounded snackbars, stadium-shaped buttons with 48dp targets, thumb-icon switches, 20dp rounded cards, and rounded linear progress with track gap.
### Changed
- Visual density switched from compact to standard for expressive-sized touch targets and spacing.

## [8.4.3] - 2026-09-20
### Changed
- On wide screens (tablets / desktop windows, >600px) the Language, Display and About screens now open as a centered bottom sheet capped at 600px wide with a dimmed, tap-to-dismiss barrier, instead of a stretched full-screen page. This also replaces the 8.4.2 status-bar workaround for those routes, since the sheet is height-capped below the status bar.

## [8.4.2] - 2026-09-20
### Fixed
- Language, Display and About screens no longer draw under the status bar on wide screens (tablets / WayDroid, >600px): the full-screen route now applies a top safe area on a surface-colored background.

## [8.4.1] - 2026-09-20
### Fixed
- Android debug/release builds now work on machines whose default JDK is 25: Flutter is pointed at JDK 21 (compatible with Gradle 8.14 / AGP 8.13).
- Upgraded `font_awesome_flutter` to 11.0.0, which no longer extends the now-`final` `IconData` class (fixes the Dart compile error on Flutter 3.47); the About screen's social-icon helper now takes `FaIconData`.
- Forced `compileSdk` 36 on plugin subprojects after evaluation so plugins that hardcode an old `compileSdk` (e.g. `native_toast`) pass the AAR metadata check.

## [8.4.0] - 2026-09-17
### Changed
- Redesigned the Home "App List" screen with a Material 3 Expressive look: pill-shaped filter chips with per-category counts and color dots, a "N safe to remove" summary line, rounded tonal app cards with a colored risk chip, and a floating pill-shaped multi-select action bar. Dynamic color / light-dark-system theming is unaffected.

## [8.3.0] - 2026-09-09
### Changed
- The app no longer blocks the whole UI on the Splash screen until Shizuku is installed, running, and permitted — users now land on Home right away.
### Added
- A `ShizukuRequiredSheet` bottom sheet that appears only when a privileged action (uninstall/restore) actually needs Shizuku and it isn't ready, guiding the user to install it, open it, or grant permission, then retry.
### Removed
- The periodic Shizuku-status polling and full-screen gate previously on `SplashScreen` (`splash_screen_provider.dart`).

## [8.1.5] -2025-01-18
## Added
- Ads changes
- 3 Ad free Subscriptions
- AdBlock Checkers
- app update popup
- translations for paywall
- remove ads for subscribers
## [8.0.4] -2025-01-12
### Added
- firebase cloudStore for sponsors list
### Fixed
- analyse screen bad value error
- converted from SlidableAction to CustomSlidableAction for icon color
- fixed apps not refreshing for app change activities


## [8.0.3] - 2025-01-12
### Added
- category apps count


## [8.0.2] - 2025-01-10
### Added
- Warning message displayed at app start.
- Updated translations.

## [8.0.1] - 2025-01-09
### Changed
- Updated app icons.

## [8.0.0] - 2025-01-08
### Added
- Removed dependency on a-shell app.
- Integrated new plugin `Shizuku-api` and configured it.
- Multi-icon feature for apps.
- Redesigned UI for better user-friendliness, including safeguards against accidentally uninstalling important apps by categorizing them.
- In-app logs for better transparency and debugging.

## [7.0.0] - 2024-10-27
### Fixed
- Fixed glitch causing installed app icons not to display correctly.
- Resolved issue with unloaded banner ads taking up half the screen.

## [6.0.0] - 2024-10-13
### Added
- Initial commit of the app.
- Requires two external apps to work .

## [1.0.0 - 5.0.0] - 2023-09-29
### Added
- Developed with the Sketch-ware Android app.
