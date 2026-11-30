# Debloater (System App Remover)

<p align="center">
  <img src="assets/logo.png" alt="Debloater Logo" width="128" height="128">
</p>

<p align="center">
  <strong>Effortlessly remove and manage system bloatware on Android without root or a PC.</strong>
</p>

<p align="center">
  <a href="https://github.com/santhosh-D-subramani/Debloater/releases">
    <img src="https://img.shields.io/badge/GitHub_Releases-24292e?style=for-the-badge&logo=github&logoColor=white" alt="GitHub Releases">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-GPLv3-blue.svg?style=for-the-badge" alt="License: GPL v3">
  </a>
</p>

---

## Overview

**Debloater (System App Remover)** is a modern Flutter application designed to help Android users safely uninstall, disable, and manage pre-installed system apps and bloatware from their devices.

Unlike legacy tools that require connecting to a computer via ADB or manually copying commands into third-party terminal apps, Debloater executes privileged Android Package Manager commands directly on your device via the [Shizuku API](https://pub.dev/packages/shizuku_api).

---

## Screenshots

<p align="center">
  <img src="Screenshots/mobile/home.png" width="30%" alt="Home Screen">&nbsp;
  <img src="Screenshots/mobile/selected_home.png" width="30%" alt="App Selection">&nbsp;
  <img src="Screenshots/mobile/analysewithoptions.png" width="30%" alt="Review & Actions">
</p>
<p align="center">
  <img src="Screenshots/mobile/category.png" width="30%" alt="Filter Categories">&nbsp;
  <img src="Screenshots/mobile/restoreanalyse.png" width="30%" alt="Restore Screen">&nbsp;
  <img src="Screenshots/mobile/settings.png" width="30%" alt="Settings Screen">
</p>

---

## Key Features

- **Direct On-Device ADB Execution**:
  - Leverages Shizuku to execute privileged package management commands directly on Android without requiring root access or a PC.
  - Powered by our custom Flutter plugin: [`shizuku_api`](https://pub.dev/packages/shizuku_api).

- **Intelligent Package Categorization (UAD Lists)**:
  - Synchronized with the community [Universal Android Debloater](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) database and live GitHub safety overrides (`uad_overrides.json`).
  - Packages are categorized for maximum safety:
    - `Recommended`: Safe to remove with zero impact on core system stability.
    - `Advanced`: Safe for advanced users; minor non-critical feature loss may occur.
    - `Expert`: May break specialized system features.
    - `Unsafe`: Essential system packages; removal is strongly discouraged.
    - `Wont Uninstall`: Manufacturer/carrier-locked packages protected by OEM policies (e.g., Knox MDM).

- **Granular Actions & Flexible Removal Modes**:
  - **Uninstall**: `pm uninstall --user 0 <package>`
  - **Uninstall with Data (Keep Data)**: `pm uninstall -k --user 0 <package>`
  - **Disable**: `pm disable-user --user 0 <package>`
  - **Clear Data**: `pm clear --user 0 <package>`
  - Perform actions per app directly from app tiles or batch-process multiple selected applications at once.

- **One-Tap Restoration**:
  - Restores previously uninstalled system packages instantly via `cmd package install-existing <package>` and `pm enable <package>`.
  - Tracks all previous actions in local history for easy undo and auditing.

- **Safety-First Design**:
  - Built-in 5-second confirmation countdown lock for risky non-recommended package removals.
  - Informative manufacturer protection banners and warnings to prevent accidental removal of mission-critical services.

- **Modern Material 3 UI & Responsive Layout**:
  - Dynamic color support based on Android wallpaper theme (Monet).
  - Dark and light theme modes with customizable accent palettes.
  - Tailored responsive layouts optimized for phones, foldables, and tablets.

- **Multi-Language Support**:
  - English (`en`)
  - German (`de`)
  - Spanish (`es`)
  - French (`fr`)
  - Hindi (`hi`)
  - Japanese (`ja`)
  - Portuguese (`pt`)
  - Russian (`ru`)
  - Tamil (`ta`)
  - Chinese (`zh`)

- **Privacy-First & Completely Free**:
  - **No Ads**: 100% ad-free experience.
  - **No Telemetry / Tracking**: All operations execute locally; zero analytics or personal data collection.

---

## Requirements

1. **Android 7.0 (Nougat)** or higher.
2. **[Shizuku](https://shizuku.rikka.app/)** installed and running on your device (can be started via Wireless Debugging on Android 11+, or via computer ADB once per reboot).

---

## Building from Source

```bash
# Clone the repository
git clone https://github.com/santhosh-D-subramani/Debloater.git
cd Debloater

# Get dependencies
flutter pub get

# Run the app
flutter run
```

---

## Contributing

Contributions from the community are warmly welcomed! Feel free to:
- Report bugs and request features via [GitHub Issues](https://github.com/santhosh-D-subramani/Debloater/issues).
- Submit Pull Requests for optimizations, UI enhancements, or new package override rules in `uad_overrides.json`.
- Help improve translations in the `lib/l10n/` directory.

---

## License

This project is licensed under the [GNU General Public License v3.0](LICENSE).
- You are free to inspect, modify, and redistribute the application under the terms of the GPL-3.0 license.
- Commercial reselling of this app is strictly prohibited.
