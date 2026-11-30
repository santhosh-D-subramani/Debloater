import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/Widgets/app_loader.dart';
import 'package:systemappremover/Features/Home/home_provider.dart';

/// An installed app's icon in a rounded tonal container (the same treatment
/// as the Home app cards), with the expressive loader while it loads.
class AppIconBox extends ConsumerWidget {
  const AppIconBox({super.key, required this.packageName, this.size = 44});

  final String packageName;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconAsync = ref.watch(appIconProvider(packageName));

    Widget fallback() => Icon(
          Icons.android_rounded,
          size: size * 0.55,
          color: colorScheme.onSurfaceVariant,
        );

    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.32),
      child: Container(
        width: size,
        height: size,
        color: colorScheme.surfaceContainerHigh,
        alignment: Alignment.center,
        child: iconAsync.when(
          data: (iconBytes) => iconBytes != null && iconBytes.isNotEmpty
              ? Image.memory(iconBytes, fit: BoxFit.contain, gaplessPlayback: true)
              : fallback(),
          loading: () => AppLoader(size: size * 0.55),
          error: (_, __) => fallback(),
        ),
      ),
    );
  }
}
