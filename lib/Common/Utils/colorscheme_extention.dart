import 'package:flutter/material.dart';

extension ColorSchemeExtension on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;

  Color get primaryColor => colors.primary;
  Color get onPrimaryColor => colors.onPrimary;
  Color get secondaryColor => colors.secondary;
  Color get onSecondaryColor => colors.onSecondary;
  Color get backgroundColor => colors.surface;
  Color get onBackgroundColor => colors.onSurface;
  Color get surfaceColor => colors.surface;
  Color get onSurfaceColor => colors.onSurface;
  Color get errorColor => colors.error;
  Color get onErrorColor => colors.onError;
  Color get primaryContainerColor => colors.primaryContainer;
  Color get onPrimaryContainerColor => colors.onPrimaryContainer;
  Color get secondaryContainerColor => colors.secondaryContainer;
  Color get onSecondaryContainerColor => colors.onSecondaryContainer;
  Color get surfaceVariantColor => colors.surfaceContainerHighest;
  Color get onSurfaceVariantColor => colors.onSurfaceVariant;
  Color get outlineColor => colors.outline;
  Color get shadowColor => colors.shadow;
  Color get inverseSurfaceColor => colors.inverseSurface;
  Color get onInverseSurfaceColor => colors.onInverseSurface;
  Color get inversePrimaryColor => colors.inversePrimary;
}
