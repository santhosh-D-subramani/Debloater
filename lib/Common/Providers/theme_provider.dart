import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ColorMode { system, custom }

const defaultColor = Color(0xFF6200EE);

class DynamicColors {
  final ColorScheme light;
  final ColorScheme dark;

  const DynamicColors({
    required this.light,
    required this.dark,
  });
}

Future<DynamicColors?> getDynamicColors() async {
  try {
    final corePalette = await DynamicColorPlugin.getCorePalette();
    if (corePalette != null) {
      debugPrint('dynamic_color: Core palette detected.');
      return DynamicColors(
        light: corePalette.toColorScheme(),
        dark: corePalette.toColorScheme(brightness: Brightness.dark),
      );
    }
  } catch (e) {
    debugPrint('dynamic_color: Failed to obtain core palette.');
  }
  return null;
}

class ThemeState {
  final ThemeMode themeMode;
  final ColorMode colorMode;
  final bool pureDarkMode;
  final Color seedColor;
  final DynamicColors dynamicColors;

  ThemeState({
    required this.themeMode,
    required this.colorMode,
    required this.pureDarkMode,
    required this.seedColor,
    required this.dynamicColors,
  });

  ThemeState copyWith({
    ThemeMode? themeMode,
    ColorMode? colorMode,
    bool? pureDarkMode,
    Color? seedColor,
    DynamicColors? dynamicColors,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      colorMode: colorMode ?? this.colorMode,
      pureDarkMode: pureDarkMode ?? this.pureDarkMode,
      seedColor: seedColor ?? this.seedColor,
      dynamicColors: dynamicColors ?? this.dynamicColors,
    );
  }
}

class ThemeNotifier extends StateNotifier<ThemeState> {
  ThemeNotifier() : super(_initialState);

  static final ThemeState _initialState = ThemeState(
    themeMode: ThemeMode.system,
    colorMode: ColorMode.system,
    pureDarkMode: false,
    seedColor: defaultColor,
    dynamicColors: DynamicColors(
      light: ColorScheme.fromSeed(seedColor: defaultColor),
      dark: ColorScheme.fromSeed(
          seedColor: defaultColor, brightness: Brightness.dark),
    ),
  );

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final themeModeIndex = prefs.getInt('themeMode') ?? 0;
    final colorModeIndex = prefs.getInt('colorMode') ?? 0;
    final seedColorValue = prefs.getInt('seedColor') ?? defaultColor.toARGB32();
    final pureDarkMode = prefs.getBool('pureDarkMode') ?? false;

    final dynamicColors = await getDynamicColors();
    if (!mounted) return;

    state = state.copyWith(
      themeMode: ThemeMode.values[themeModeIndex],
      colorMode: ColorMode.values[colorModeIndex],
      seedColor: Color(seedColorValue),
      pureDarkMode: pureDarkMode,
      dynamicColors: dynamicColors ?? state.dynamicColors,
    );
  }

  Future<void> savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', state.themeMode.index);
    await prefs.setInt('colorMode', state.colorMode.index);
    await prefs.setInt('seedColor', state.seedColor.toARGB32());
    await prefs.setBool('pureDarkMode', state.pureDarkMode);
  }

  void updateThemeMode(ThemeMode newThemeMode) {
    state = state.copyWith(themeMode: newThemeMode);
    savePreferences();
  }

  void updateColorMode(ColorMode newColorMode) {
    state = state.copyWith(colorMode: newColorMode);
    savePreferences();
  }

  void updateSeedColor(Color newSeedColor) {
    state = state.copyWith(seedColor: newSeedColor);
    savePreferences();
  }

  void updatePureDarkMode(bool isPureDarkMode) {
    state = state.copyWith(pureDarkMode: isPureDarkMode);
    savePreferences();
  }

  void updateDynamicColors(DynamicColors newDynamicColors) {
    state = state.copyWith(dynamicColors: newDynamicColors);
  }
}

ThemeData getTheme(
  ColorMode colorMode,
  Brightness brightness,
  DynamicColors? dynamicColors,
  Color seedColor,
  bool pureDarkMode,
) {
  final colorScheme =
      _determineColorScheme(colorMode, brightness, dynamicColors, seedColor);

  final isPureDark = pureDarkMode && brightness == Brightness.dark;

  final scheme = isPureDark
      ? colorScheme.copyWith(
          surface: Colors.black,
        )
      : colorScheme.copyWith(
          surfaceTint: seedColor, // Use the seed color for blending
        );

  final base = ThemeData(
    colorScheme: scheme,
    fontFamily: "Exo2",
    useMaterial3: true,
    visualDensity: VisualDensity.standard,
  );
  return _withExpressiveComponents(base, scheme);
}

/// Material 3 Expressive component styling: large rounded shapes, fully
/// rounded (stadium) buttons with 48dp targets, floating snackbars, tonal
/// dialog/sheet surfaces. Applied once here so every dialog, snackbar, sheet,
/// button and switch in the app picks it up without per-call styling.
ThemeData _withExpressiveComponents(ThemeData base, ColorScheme scheme) {
  const stadium = StadiumBorder();
  final largeShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(28),
  );
  final buttonSize = WidgetStateProperty.all(const Size(64, 48));
  final buttonPadding = WidgetStateProperty.all(
    const EdgeInsets.symmetric(horizontal: 24),
  );
  final buttonShape = WidgetStateProperty.all<OutlinedBorder>(stadium);

  ButtonStyle buttonStyle() => ButtonStyle(
        minimumSize: buttonSize,
        padding: buttonPadding,
        shape: buttonShape,
      );

  return base.copyWith(
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      shape: largeShape,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: scheme.inverseSurface,
      contentTextStyle: TextStyle(color: scheme.onInverseSurface),
      actionTextColor: scheme.inversePrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(16),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      modalBackgroundColor: scheme.surfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearMinHeight: 8,
      borderRadius: BorderRadius.circular(4),
      trackGap: 4,
      stopIndicatorRadius: 2,
      // year2023: false opts into the 2024 (M3 Expressive-era) appearance:
      // gapped track + stop indicator. The flag is marked deprecated because
      // it will become the default, not because opting in is discouraged.
      // ignore: deprecated_member_use
      year2023: false,
    ),
    // ignore: deprecated_member_use
    sliderTheme: const SliderThemeData(year2023: false),
    switchTheme: SwitchThemeData(
      thumbIcon: WidgetStateProperty.resolveWith(
        (states) => Icon(
          states.contains(WidgetState.selected) ? Icons.check : Icons.close,
          size: 16,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        shape: buttonShape,
        minimumSize: WidgetStateProperty.all(const Size(0, 44)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(style: buttonStyle()),
    elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyle()),
    outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle()),
    textButtonTheme: TextButtonThemeData(style: buttonStyle()),
  );
}

ColorScheme _determineColorScheme(
  ColorMode mode,
  Brightness brightness,
  DynamicColors? dynamicColors,
  Color seedColor,
) {
  final defaultColorScheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: brightness,
  );

  ColorScheme? colorSchemePull() {
    switch (mode) {
      case ColorMode.system:
        final dyn = brightness == Brightness.light
            ? dynamicColors?.light
            : dynamicColors?.dark;
        return dyn == null ? null : _withSurfaceContainers(dyn);
      case ColorMode.custom:
        return defaultColorScheme;
    }
  }

  return colorSchemePull() ?? defaultColorScheme;
}

/// `CorePalette.toColorScheme()` (dynamic_color) doesn't set the
/// `surfaceContainer*` roles, and Flutter falls back to plain `surface` for
/// them, so every tonal card/pill/sheet collapses into one flat color. Rebuild
/// the roles the M3 way: tint the palette's own surface with its primary at the
/// standard elevation-overlay levels.
ColorScheme _withSurfaceContainers(ColorScheme scheme) {
  final isLight = scheme.brightness == Brightness.light;
  Color tint(double alpha) => Color.alphaBlend(
        scheme.primary.withValues(alpha: alpha),
        scheme.surface,
      );
  return scheme.copyWith(
    surfaceContainerLowest: isLight
        ? Color.alphaBlend(
            Colors.white.withValues(alpha: 0.6), scheme.surface)
        : Color.alphaBlend(
            Colors.black.withValues(alpha: 0.25), scheme.surface),
    surfaceContainerLow: tint(0.05),
    surfaceContainer: tint(0.08),
    surfaceContainerHigh: tint(0.11),
    surfaceContainerHighest: tint(0.14),
  );
}

final themeNotifierProvider =
    StateNotifierProvider<ThemeNotifier, ThemeState>((ref) {
  final notifier = ThemeNotifier();
  notifier.loadPreferences();
  return notifier;
});
