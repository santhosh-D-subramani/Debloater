import 'package:flutter/material.dart';

/// A segmented, pill-shaped [TabBar]: tonal stadium track with a
/// primary-container stadium indicator. Works as an `AppBar.title` or
/// `AppBar.bottom`. Uses the ambient [DefaultTabController] unless a
/// [controller] is given.
class PillTabBar extends StatelessWidget implements PreferredSizeWidget {
  const PillTabBar({
    super.key,
    required this.tabs,
    this.controller,
    this.maxWidth = 480,
    this.padding = const EdgeInsets.fromLTRB(16, 0, 16, 8),
    this.alignment = Alignment.centerLeft,
  });

  final List<Widget> tabs;
  final TabController? controller;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  /// Where the bar sits once the space is wider than [maxWidth].
  final AlignmentGeometry alignment;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: padding,
      child: Align(
        alignment: alignment,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Container(
            height: 48,
            padding: const EdgeInsets.all(4),
            decoration: ShapeDecoration(
              color: colorScheme.surfaceContainerHighest,
              shape: const StadiumBorder(),
            ),
            child: TabBar(
              controller: controller,
              tabs: tabs,
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: ShapeDecoration(
                color: colorScheme.primaryContainer,
                shape: const StadiumBorder(),
              ),
              labelColor: colorScheme.onPrimaryContainer,
              unselectedLabelColor: colorScheme.onSurfaceVariant,
              labelStyle: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
              splashBorderRadius: BorderRadius.circular(999),
              overlayColor: WidgetStateProperty.all(Colors.transparent),
            ),
          ),
        ),
      ),
    );
  }
}
