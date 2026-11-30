import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

import '../utils.dart';
import 'shizuku_required_sheet.dart';

/// Why Shizuku can't run commands right now (`null` = it's ready). Watched by
/// [ShizukuStatusBanner]; invalidate it after the user has been off fixing
/// Shizuku (e.g. on app resume) to re-check.
final shizukuStatusProvider =
    FutureProvider.autoDispose<ShizukuStatus?>((ref) async {
  if (!Platform.isAndroid) return null;
  try {
    return await Utils.checkShizukuStatus();
  } catch (_) {
    // Can't tell; don't nag.
    return null;
  }
});

/// A quiet, non-blocking banner on Home shown only while Shizuku isn't ready,
/// with one tap to the same guided sheet that appears when an action needs it.
class ShizukuStatusBanner extends ConsumerWidget {
  const ShizukuStatusBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(shizukuStatusProvider).valueOrNull;
    if (status == null) return const SizedBox.shrink();

    final translation = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final message = switch (status) {
      ShizukuStatus.notInstalled => translation.shizukuNotInstalledWarning,
      ShizukuStatus.notRunning => translation.shizukuNotRunningWarning,
      ShizukuStatus.permissionDenied =>
        translation.shizukuPermissionNotGrantedWarning,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: Material(
        color: colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () async {
            await showShizukuRequiredSheet(context, status);
            if (!context.mounted) return;
            ref.invalidate(shizukuStatusProvider);
          },
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
            child: Row(
              children: [
                Icon(Icons.bolt_rounded, color: colorScheme.onTertiaryContainer),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message.trim(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onTertiaryContainer,
                        ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    translation.shizukuBannerAction,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: colorScheme.onTertiaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
