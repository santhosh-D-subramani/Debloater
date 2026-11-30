import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:flutter/material.dart';

/// The app's single loading indicator: the Material 3 Expressive morphing
/// shape loader. Use this everywhere instead of `CircularProgressIndicator` /
/// `CupertinoActivityIndicator` so loading looks the same app-wide.
class AppLoader extends StatelessWidget {
  const AppLoader({
    super.key,
    this.size = 48,
    this.color,
    this.semanticsLabel,
  });

  /// Width/height of the indicator. 48 is the M3 Expressive default; use ~24
  /// for inline spots (app bars, list rows, icon placeholders).
  final double size;

  /// Defaults to the theme's primary color.
  final Color? color;

  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return ExpressiveLoadingIndicator(
      color: color ?? Theme.of(context).colorScheme.primary,
      constraints: BoxConstraints.tight(Size.square(size)),
      semanticsLabel: semanticsLabel,
    );
  }
}
