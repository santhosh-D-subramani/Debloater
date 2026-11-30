import 'package:flutter/material.dart';

/// Material 3 window size classes, by width: [compact] < 600dp (phones),
/// [medium] 600-839dp (portrait tablets, foldables, landscape phones) and
/// [expanded] >= 840dp (landscape tablets, desktop windows).
enum WindowSize {
  compact,
  medium,
  expanded;

  static WindowSize fromWidth(double width) {
    if (width < 600) return compact;
    if (width < 840) return medium;
    return expanded;
  }
}

extension MediaqueryExtentions on BuildContext {

  double get screenWidth => MediaQuery.of(this).size.width;

  WindowSize get windowSize => WindowSize.fromWidth(MediaQuery.sizeOf(this).width);
}
