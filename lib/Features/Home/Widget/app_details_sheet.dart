import 'package:device_apps_ng/device_apps_ng.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../Common/Utils/logger.dart';
import 'package:systemappremover/Common/Widgets/adaptive_sheet.dart';
import 'package:systemappremover/Common/Widgets/app_icon_box.dart';
import 'package:systemappremover/Common/Widgets/risk_chip.dart';
import 'package:systemappremover/Common/utils.dart';
import 'package:systemappremover/Features/Home/Service/removal_service.dart';
import 'package:systemappremover/Features/Home/home_provider.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

const _log = AppLogger('AppDetails');

/// Opens the details sheet for [app]: version, install/update dates, state,
/// paths and its UAD category, with shortcuts to the system App info page and
/// to launch the app, plus per-app actions: Remove (via the Review flow,
/// [onRemove]), Enable (when disabled) and Clear data.
Future<void> showAppDetailsSheet(
  BuildContext context,
  Application app,
  String? removalType, {
  VoidCallback? onRemove,
}) {
  return showAdaptiveSheet<void>(
    context: context,
    builder: (_) => AppDetailsSheet(
      app: app,
      removalType: removalType,
      onRemove: onRemove,
    ),
  );
}

class AppDetailsSheet extends ConsumerStatefulWidget {
  const AppDetailsSheet({
    super.key,
    required this.app,
    this.removalType,
    this.onRemove,
  });

  final Application app;

  /// UAD category (`Recommended`, `Advanced`, ...) or null when unknown.
  final String? removalType;

  /// Opens the Review & Remove flow for this app (owned by Home so it keeps
  /// the same ad/selection behaviour as removing from the list).
  final VoidCallback? onRemove;

  @override
  ConsumerState<AppDetailsSheet> createState() => _AppDetailsSheetState();
}

class _AppDetailsSheetState extends ConsumerState<AppDetailsSheet> {
  bool _busy = false;

  Application get app => widget.app;
  String? get removalType => widget.removalType;

  static String _date(int millis) {
    if (millis <= 0) return '';
    final d = DateTime.fromMillisecondsSinceEpoch(millis);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)}';
  }

  /// Runs [action], reports the outcome in a snackbar (the messenger belongs to
  /// the app, so it outlives this sheet), refreshes Home and closes the sheet.
  Future<void> _runAction(
    Future<RemovalResult> Function(BuildContext context) action,
    String Function(AppLocalizations t, String appName) successText,
    String Function(AppLocalizations t, String appName) failureText,
  ) async {
    final translation = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final systemAppsNotifier = ref.read(systemAppsProvider.notifier);
    setState(() => _busy = true);
    try {
      final result = await action(context);
      if (result.outcome == RemovalOutcome.shizukuUnavailable) {
        // runShellCommand already showed the "Shizuku needed" sheet.
        return;
      }
      systemAppsNotifier.fetchApps(true, force: true);
      if (mounted) {
        messenger.showSnackBar(SnackBar(
          content: Text(result.isSuccess
              ? successText(translation, app.appName)
              : failureText(translation, app.appName)),
        ));
      }
      if (navigator.mounted) navigator.pop();
    } catch (e, st) {
      _log.e('Action failed for ${app.packageName}', e, st);
      if (mounted) {
        messenger.showSnackBar(SnackBar(
          content: Text(failureText(translation, app.appName)),
        ));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmClearData() async {
    final translation = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translation.appDetailsClearConfirmTitle),
        content: Text(translation.appDetailsClearConfirmBody(app.appName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(translation.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(translation.continueAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _runAction(
      (ctx) =>
          RemovalService.clearData(app.packageName, app.appName, context: ctx),
      (t, name) => t.appDetailsClearDone(name),
      (t, name) => t.appDetailsClearFailed(name),
    );
  }

  Future<void> _enable() => _runAction(
        (ctx) =>
            RemovalService.restore(app.packageName, app.appName, context: ctx),
        (t, name) => t.successfullyRestored(name),
        (t, name) => t.failedToRestore(name),
      );

  Future<void> _launch(BuildContext context) async {
    try {
      final translation = AppLocalizations.of(context)!;
      final launched = await DeviceApps.openApp(app.packageName);
      if (!context.mounted) return;
      if (launched) {
        Navigator.pop(context);
      } else {
        Utils.showSnackBar(context, translation.appDetailsCantLaunch);
      }
    } catch (e, st) {
      _log.e('Failed to launch ${app.packageName}', e, st);
    }
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final na = translation.appDetailsNotAvailable;
    final isUninstalled =
        ref.watch(isUninstalledPackageProvider(app.packageName));

    return Material(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  AppIconBox(packageName: app.packageName, size: 64),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          app.appName,
                          style: theme.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          app.packageName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontFamily: 'monospace',
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: translation.closeBtn,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                translation.appDetailsTitle,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _DetailRow(
                label: translation.appDetailsVersion,
                value: '${app.versionName ?? na} (${app.versionCode})',
              ),
              _DetailRow(
                label: translation.appDetailsStatus,
                value: isUninstalled
                    ? translation.uninstalledLabel
                    : (app.enabled
                        ? translation.appDetailsEnabled
                        : translation.appDetailsDisabled),
              ),
              if (removalType != null)
                _DetailRow(
                  label: translation.appDetailsRisk,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: RiskChip(removalType: removalType!),
                  ),
                ),
              _DetailRow(
                label: translation.appDetailsInstalled,
                value: _date(app.installTimeMillis).isEmpty
                    ? na
                    : _date(app.installTimeMillis),
              ),
              _DetailRow(
                label: translation.appDetailsUpdated,
                value: _date(app.updateTimeMillis).isEmpty
                    ? na
                    : _date(app.updateTimeMillis),
              ),
              _DetailRow(
                  label: translation.appDetailsApkPath, value: app.apkFilePath),
              _DetailRow(
                  label: translation.appDetailsDataDir,
                  value: app.dataDir ?? na),
              const SizedBox(height: 24),
              if (_busy) const LinearProgressIndicator(),
              if (_busy) const SizedBox(height: 12),
              if (!isUninstalled) ...[
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy
                            ? null
                            : () {
                                try {
                                  DeviceApps.openAppSettings(app.packageName);
                                  Navigator.pop(context);
                                } catch (e, st) {
                                  _log.e('Failed to open app settings for ${app.packageName}', e, st);
                                }
                              },
                        icon: const Icon(Icons.settings_rounded),
                        label: Text(translation.appDetailsOpenSettings),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _busy ? null : () => _launch(context),
                        icon: const Icon(Icons.open_in_new_rounded),
                        label: Text(translation.appDetailsLaunch),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              if (removalType == 'CantUninstall' && !isUninstalled) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        size: 20,
                        color: colorScheme.error,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          translation.cantUninstallDetailWarning,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  if (widget.onRemove != null &&
                      !isUninstalled &&
                      removalType != 'CantUninstall')
                    FilledButton.tonalIcon(
                      onPressed: _busy
                          ? null
                          : () {
                              Navigator.pop(context);
                              widget.onRemove!();
                            },
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: Text(translation.appDetailsRemove),
                    ),
                  if (isUninstalled)
                    FilledButton.tonalIcon(
                      onPressed: _busy ? null : _enable,
                      icon: const Icon(Icons.restore_rounded),
                      label: Text(translation.restore),
                    ),
                  if (!app.enabled && !isUninstalled)
                    FilledButton.tonalIcon(
                      onPressed: _busy ? null : _enable,
                      icon: const Icon(Icons.restore_rounded),
                      label: Text(translation.appDetailsEnable),
                    ),
                  if (!isUninstalled)
                    OutlinedButton.icon(
                      onPressed: _busy ? null : _confirmClearData,
                      icon: const Icon(Icons.cleaning_services_outlined),
                      label: Text(translation.appDetailsClearData),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, this.value, this.child})
      : assert(value != null || child != null);

  final String label;
  final String? value;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
          Expanded(
            flex: 3,
            child: child ??
                SelectableText(
                  value!,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
          ),
        ],
      ),
    );
  }
}
