import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Shows [builder] as a sheet that fits the screen: the Cupertino-style sheet
/// on phones, and on wide screens (tablets / desktop windows, >600px) a
/// [maxWidth]-wide (default 600dp) modal bottom sheet that sizes to its
/// content, capped at [maxHeight].
///
/// With [dismissible] false the sheet can't be closed by drag or barrier tap
/// (e.g. while a purchase may be in flight) - the content must pop itself.
Future<T?> showAdaptiveSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool dismissible = true,
  double maxWidth = 600,
  double maxHeight = double.infinity,
}) {
  if (MediaQuery.of(context).size.width <= 600) {
    return showCupertinoSheet<T>(
      context: context,
      enableDrag: dismissible,
      // ignore: deprecated_member_use
      builder: builder,
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: dismissible,
    enableDrag: dismissible,
    useSafeArea: true,
    clipBehavior: Clip.antiAlias,
    constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: maxHeight),
    builder: builder,
  );
}
