import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile(
      {super.key,
      required this.child,
      this.color,
      this.height,
      this.topPadding,
      this.horizontalPadding});
  final Widget child;
  final Color? color;
  final double? height;
  final double? topPadding;

  /// Fixed left/right gutter. Defaults to a value derived from the screen
  /// width; pass it when the tile sits in something narrower than the screen
  /// (e.g. a 600dp sheet) so it isn't inset as if it were full screen.
  final double? horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double screenWidth = MediaQuery.of(context).size.width;

    // Calculate horizontal padding based on screen width
    double gutter;
    if (horizontalPadding != null) {
      gutter = horizontalPadding!;
    } else if (screenWidth < 600) {
      gutter = 8.0;
    } else if (screenWidth >= 600 && screenWidth <= 1200) {
      gutter = 8 + ((screenWidth - 600) / 600) * (64 - 8);
    } else {
      gutter = 64.0;
    }
    return Padding(
      padding: EdgeInsets.only(
        left: gutter,
        right: gutter,
        top: topPadding ?? 0,
        bottom: 8,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: height,
          constraints: const BoxConstraints(maxWidth: 600),
          color: color ?? theme.colorScheme.surfaceContainer,
          child: child,
        ),
      ),
    );
  }
}
