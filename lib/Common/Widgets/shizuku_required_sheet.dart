import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../common.dart';
import '../utils.dart';
import 'custom_list_tile.dart';
import 'pre_apps_widget.dart';

/// Why Shizuku isn't ready to run a privileged command right now.
enum ShizukuStatus { notInstalled, notRunning, permissionDenied }

/// Shows the "Shizuku needed" bottom sheet, guiding the user to fix
/// [status] instead of silently blocking the rest of the app.
///
/// Safe to call even if a sheet is already showing for the same reason -
/// callers should still avoid stacking sheets by checking mounted state,
/// but this widget itself does not gate any other screen.
Future<void> showShizukuRequiredSheet(
  BuildContext context,
  ShizukuStatus status,
) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => ShizukuRequiredSheet(status: status),
  );
}

class ShizukuRequiredSheet extends StatelessWidget {
  const ShizukuRequiredSheet({super.key, required this.status});

  final ShizukuStatus status;

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    translation.shizukuRequiredSheetTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              translation.shizukuRequiredSheetSubtitle,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            _statusMessage(context, translation),
            const SizedBox(height: 16),
            ..._actions(context, translation),
          ],
        ),
      ),
    );
  }

  Widget _statusMessage(BuildContext context, AppLocalizations translation) {
    final String message = switch (status) {
      ShizukuStatus.notInstalled => translation.shizukuNotInstalledWarning,
      ShizukuStatus.notRunning => translation.shizukuNotRunningWarning,
      ShizukuStatus.permissionDenied =>
        translation.shizukuPermissionNotGrantedWarning,
    };
    return CustomListTile(
      child: ListTile(
        leading: const Icon(Icons.info_outline_rounded),
        title: Text(message),
      ),
    );
  }

  List<Widget> _actions(BuildContext context, AppLocalizations translation) {
    switch (status) {
      case ShizukuStatus.notInstalled:
        return [
          AppsWidget(
            title: translation.installShizukuButton,
            leadingIcon: 'assets/shizuku.png',
            link: shizukuPlaystoreLink,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              Utils.openUrl(shizukuHelpPage);
            },
            child: Text(translation.shizukuNotInstalledGuide),
          ),
        ];
      case ShizukuStatus.notRunning:
        return [
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              Utils.openShizuku(context);
            },
            child: Text(translation.openShizukuButton),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              Utils.openUrl(shizukuHelpPage);
            },
            child: Text(translation.shizukuNotInstalledGuide),
          ),
        ];
      case ShizukuStatus.permissionDenied:
        return [
          FilledButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await Utils.requestShizukuPermission();
            },
            child: Text(translation.grantShizukuPermissionButton),
          ),
        ];
    }
  }
}
