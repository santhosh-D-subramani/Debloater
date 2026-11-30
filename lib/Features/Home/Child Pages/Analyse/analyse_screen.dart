import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/Widgets/app_icon_box.dart';
import 'package:systemappremover/Common/Widgets/app_loader.dart';
import 'package:systemappremover/Common/Widgets/custom_list_tile.dart';
import 'package:systemappremover/Common/Widgets/expressive_empty_state.dart';
import 'package:systemappremover/Common/Widgets/pill_tab_bar.dart';
import 'package:systemappremover/Common/Widgets/risk_chip.dart';
import 'package:systemappremover/Features/Home/Service/removal_service.dart';
import 'package:systemappremover/Features/Home/home_provider.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

import '../History/Model/apps_modal.dart';
import 'analyse_provider.dart';

/// Review & Remove: shows the apps about to be removed with their risk, lets
/// the user pick *how* to remove them, runs the removal with live progress,
/// and offers Undo. Opened from the Home selection bar and from History.
class AnalyseScreen extends ConsumerStatefulWidget {
  const AnalyseScreen({super.key, required this.apps});

  final List<AppsModel> apps;

  @override
  ConsumerState createState() => _AnalyseScreenState();
}

class _AnalyseScreenState extends ConsumerState<AnalyseScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(removalSessionProvider.notifier).load(widget.apps);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Removes [targets], asking for an explicit OK first when any of them is
  /// marked Unsafe. Apps that can't be uninstalled at all are skipped.
  Future<void> _remove(List<AppsModel> targets, {RemovalMethod? method}) async {
    final uadMap = ref.read(uadRemovalMapProvider);
    final removable =
        targets.where((a) => uadMap[a.packageName] != 'CantUninstall').toList();
    if (removable.isEmpty) return;

    final unsafe =
        removable.where((a) => uadMap[a.packageName] == 'Unsafe').toList();
    final sessionNotifier = ref.read(removalSessionProvider.notifier);
    if (unsafe.isNotEmpty && !await _confirmUnsafe(unsafe)) return;
    if (!mounted) return;

    await sessionNotifier.remove(removable, context, methodOverride: method);
  }

  Future<bool> _confirmUnsafe(List<AppsModel> unsafe) async {
    final translation = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    bool understood = false;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          icon: Icon(Icons.warning_amber_rounded,
              color: colorScheme.error, size: 32),
          title: Text(translation.unsafeConfirmTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(translation.unsafeConfirmBody),
                const SizedBox(height: 12),
                for (final app in unsafe)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text('• ${app.appName}',
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                  ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: understood,
                  onChanged: (v) =>
                      setDialogState(() => understood = v ?? false),
                  title: Text(translation.unsafeConfirmCheckbox),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(translation.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.error,
                foregroundColor: colorScheme.onError,
              ),
              onPressed: understood ? () => Navigator.of(ctx).pop(true) : null,
              child: Text(translation.continueAction),
            ),
          ],
        ),
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _restore(List<AppsModel> targets) async {
    final sessionNotifier = ref.read(removalSessionProvider.notifier);
    final results = await sessionNotifier.restore(targets, context);
    if (mounted) _reportRestore(results);
  }

  Future<void> _undo() async {
    final sessionNotifier = ref.read(removalSessionProvider.notifier);
    final results = await sessionNotifier.undoLastRun(context);
    if (mounted) _reportRestore(results);
  }

  void _reportRestore(List<RemovalResult> results) {
    if (results.isEmpty) return;
    // When Shizuku wasn't ready the "Shizuku needed" sheet already explained.
    if (results.any((r) => r.outcome == RemovalOutcome.shizukuUnavailable)) {
      return;
    }
    final translation = AppLocalizations.of(context)!;
    final success = results.where((r) => r.isSuccess).length;
    final fail = results.length - success;
    final text = results.length == 1
        ? (success == 1
            ? translation.successfullyRestored(results.first.appName)
            : translation.failedToRestore(results.first.appName))
        : translation.restoreComplete(success, fail);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final session = ref.watch(removalSessionProvider);
    final uadMap = ref.watch(uadRemovalMapProvider);
    final onDevice = session.onDevice;
    final removed = session.removed;

    return PopScope(
      // Leaving mid-run would strand the run half done.
      canPop: !session.busy,
      child: Scaffold(
        appBar: AppBar(
          title: Text(translation.reviewTitle),
          bottom: PillTabBar(
            controller: _tabController,
            maxWidth: 720,
            alignment: Alignment.center,
            tabs: [
              _pillTab(Icons.cleaning_services_rounded,
                  '${translation.analyseStillInDeviceTitle} (${onDevice.length})'),
              _pillTab(Icons.restore_from_trash_rounded,
                  '${translation.reviewRemovedTab} (${removed.length})'),
            ],
          ),
        ),
        body: Column(
          children: [
            if (session.busy)
              LinearProgressIndicator(
                value: session.total == 0 ? null : session.done / session.total,
              ),
            Expanded(
              // A centered column on wide screens (tablets), under the tabs.
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 752),
                  child: Column(
                    children: [
                      if (session.busy && session.currentApp != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                          child: Text(
                            '${session.restoring ? translation.restoringApp(session.currentApp!) : translation.removingApp(session.currentApp!)}  '
                            '(${session.done + 1}/${session.total})',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ),
                      if (session.lastRun != null &&
                          session.lastRun!.isNotEmpty &&
                          !session.busy)
                        _ResultCard(
                          results: session.lastRun!,
                          onUndo: _undo,
                          onDismiss: () => ref
                              .read(removalSessionProvider.notifier)
                              .dismissLastRun(),
                        ),
                      Expanded(
                        child: session.loading
                            ? const Center(child: AppLoader())
                            : TabBarView(
                                controller: _tabController,
                                children: [
                                  _buildOnDeviceTab(context, session, onDevice,
                                      uadMap, translation),
                                  _buildRemovedTab(context, session, removed,
                                      uadMap, translation),
                                ],
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnDeviceTab(
    BuildContext context,
    RemovalSessionState session,
    List<AppsModel> apps,
    Map<String, String> uadMap,
    AppLocalizations translation,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    if (apps.isEmpty) {
      return ExpressiveEmptyState(
        icon: Icons.check_circle_outline,
        message: translation.noAppsFoundToUninstall,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: apps.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        if (index == 0) {
          return _RemoveControls(
            apps: apps,
            uadMap: uadMap,
            method: session.method,
            busy: session.busy,
            onMethodChanged:
                ref.read(removalSessionProvider.notifier).setMethod,
            onRemove: () => _remove(apps),
          );
        }
        final app = apps[index - 1];
        final isCantUninstall = uadMap[app.packageName] == 'CantUninstall';
        final isDisableMethod = session.method == RemovalMethod.disable;
        final isKeepDataMethod = session.method == RemovalMethod.keepData;

        Widget trailingWidget;
        if (isCantUninstall) {
          trailingWidget = IconButton(
            tooltip: translation.cantUninstallDetailWarning,
            onPressed: null,
            icon: Icon(
              Icons.shield_outlined,
              color: colorScheme.outline,
            ),
          );
        } else {
          trailingWidget = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. Disable button
              IconButton.filledTonal(
                tooltip: translation.disable,
                constraints:
                    const BoxConstraints.tightFor(width: 38, height: 38),
                padding: EdgeInsets.zero,
                onPressed: session.busy
                    ? null
                    : () => _remove([app], method: RemovalMethod.disable),
                style: IconButton.styleFrom(
                  backgroundColor: isDisableMethod
                      ? colorScheme.tertiaryContainer
                      : colorScheme.surfaceContainerHighest,
                  foregroundColor: isDisableMethod
                      ? colorScheme.onTertiaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
                icon: const Icon(Icons.pause_circle_outline_rounded, size: 20),
              ),
              const SizedBox(width: 4),
              // 2. Uninstall with Data (Keep Data) button
              IconButton.filledTonal(
                tooltip: translation.keepDataUninstall,
                constraints:
                    const BoxConstraints.tightFor(width: 38, height: 38),
                padding: EdgeInsets.zero,
                onPressed: session.busy
                    ? null
                    : () => _remove([app], method: RemovalMethod.keepData),
                style: IconButton.styleFrom(
                  backgroundColor: isKeepDataMethod
                      ? colorScheme.primaryContainer
                      : colorScheme.surfaceContainerHighest,
                  foregroundColor: isKeepDataMethod
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
                icon: const Icon(Icons.delete_sweep_rounded, size: 20),
              ),
              const SizedBox(width: 4),
              // 3. Uninstall (Full deletion) button
              IconButton.filledTonal(
                tooltip: translation.uninstall,
                constraints:
                    const BoxConstraints.tightFor(width: 38, height: 38),
                padding: EdgeInsets.zero,
                onPressed: session.busy
                    ? null
                    : () => _remove([app], method: RemovalMethod.uninstall),
                style: IconButton.styleFrom(
                  backgroundColor: (!isDisableMethod && !isKeepDataMethod)
                      ? colorScheme.error.withValues(alpha: 0.12)
                      : colorScheme.surfaceContainerHighest,
                  foregroundColor: (!isDisableMethod && !isKeepDataMethod)
                      ? colorScheme.error
                      : colorScheme.onSurfaceVariant,
                ),
                icon: const Icon(Icons.delete_outline_rounded, size: 20),
              ),
            ],
          );
        }

        return _AppListTile(
          packageName: app.packageName,
          appName: app.appName,
          removalType: uadMap[app.packageName],
          trailing: trailingWidget,
        );
      },
    );
  }

  Widget _buildRemovedTab(
    BuildContext context,
    RemovalSessionState session,
    List<AppsModel> apps,
    Map<String, String> uadMap,
    AppLocalizations translation,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    if (apps.isEmpty) {
      return ExpressiveEmptyState(
        icon: Icons.history,
        message: translation.noUninstalledAppsFound,
      );
    }

    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(12, 4, 12, 4),
          padding: const EdgeInsets.fromLTRB(20, 8, 8, 8),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  translation.safelyRestoreDeletedItems,
                  style: TextStyle(
                      color: colorScheme.onSurfaceVariant, fontSize: 12),
                ),
              ),
              TextButton.icon(
                onPressed: session.busy ? null : () => _restore(apps),
                icon: const Icon(Icons.restore_page_rounded),
                label: Text(translation.analyseRestoreAllTitle),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(8),
            itemCount: apps.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final app = apps[index];
              final disabled =
                  session.presence[app.packageName] == AppPresence.disabled;
              return _AppListTile(
                packageName: app.packageName,
                appName: app.appName,
                removalType: uadMap[app.packageName],
                disabled: disabled,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // A disabled app is still installed, so it can be
                    // uninstalled for good from here.
                    if (disabled)
                      IconButton(
                        tooltip: translation.uninstall,
                        onPressed: session.busy
                            ? null
                            : () =>
                                _remove([app], method: RemovalMethod.uninstall),
                        icon: Icon(Icons.delete_outline_rounded,
                            color: colorScheme.error),
                      ),
                    IconButton.filledTonal(
                      tooltip: translation.restore,
                      onPressed: session.busy ? null : () => _restore([app]),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.green.withValues(alpha: 0.1),
                        foregroundColor: Colors.green,
                      ),
                      icon: const Icon(Icons.restore_rounded),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Tab _pillTab(IconData icon, String label) {
    return Tab(
      height: 40,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}

/// The card above the app list: what's about to be removed (by risk), the
/// three removal methods in plain words, and the big Remove button.
class _RemoveControls extends StatelessWidget {
  const _RemoveControls({
    required this.apps,
    required this.uadMap,
    required this.method,
    required this.busy,
    required this.onMethodChanged,
    required this.onRemove,
  });

  final List<AppsModel> apps;
  final Map<String, String> uadMap;
  final RemovalMethod method;
  final bool busy;
  final ValueChanged<RemovalMethod> onMethodChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final translation = AppLocalizations.of(context)!;

    final counts = <String, int>{};
    for (final app in apps) {
      final type = uadMap[app.packageName];
      if (type != null) counts[type] = (counts[type] ?? 0) + 1;
    }
    const order = [
      'Recommended',
      'Advanced',
      'Expert',
      'Unsafe',
      'CantUninstall'
    ];
    final risky = (counts['Expert'] ?? 0) + (counts['Unsafe'] ?? 0) > 0;
    final removableCount =
        apps.where((a) => uadMap[a.packageName] != 'CantUninstall').length;
    final isDisable = method == RemovalMethod.disable;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (counts.isNotEmpty) ...[
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final type in order)
                  if (counts[type] != null)
                    RiskChip(removalType: type, count: counts[type]),
              ],
            ),
            const SizedBox(height: 12),
          ],
          Text(
            translation.reviewMethodTitle,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          _MethodOption(
            title: translation.uninstall,
            description: translation.methodUninstallDesc,
            icon: Icons.delete_outline_rounded,
            selected: method == RemovalMethod.uninstall,
            enabled: !busy,
            onTap: () => onMethodChanged(RemovalMethod.uninstall),
          ),
          _MethodOption(
            title: translation.keepDataUninstall,
            description: translation.methodKeepDataDesc,
            icon: Icons.delete_sweep_rounded,
            selected: method == RemovalMethod.keepData,
            enabled: !busy,
            onTap: () => onMethodChanged(RemovalMethod.keepData),
          ),
          _MethodOption(
            title: translation.disable,
            description: translation.methodDisableDesc,
            icon: Icons.pause_circle_outline_rounded,
            selected: method == RemovalMethod.disable,
            enabled: !busy,
            onTap: () => onMethodChanged(RemovalMethod.disable),
          ),
          if (risky && method != RemovalMethod.disable) ...[
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline_rounded,
                    size: 18, color: colorScheme.tertiary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    translation.reviewRiskHint,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor:
                    isDisable ? colorScheme.tertiary : colorScheme.error,
                foregroundColor:
                    isDisable ? colorScheme.onTertiary : colorScheme.onError,
                minimumSize: const Size.fromHeight(52),
                shape: const StadiumBorder(),
              ),
              onPressed: (busy || removableCount == 0) ? null : onRemove,
              icon: Icon(
                isDisable
                    ? Icons.pause_circle_outline_rounded
                    : (method == RemovalMethod.keepData
                        ? Icons.delete_sweep_rounded
                        : Icons.delete_outline_rounded),
              ),
              label: Text(
                isDisable
                    ? translation.disableAppsButton(removableCount)
                    : translation.removeAppsButton(removableCount),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MethodOption extends StatelessWidget {
  const _MethodOption({
    required this.title,
    required this.description,
    required this.selected,
    required this.enabled,
    required this.onTap,
    this.icon,
  });

  final String title;
  final String description;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: selected
            ? colorScheme.secondaryContainer
            : colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    selected
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_unchecked_rounded,
                    size: 20,
                    color: selected
                        ? colorScheme.onSecondaryContainer
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (icon != null) ...[
                            Icon(
                              icon,
                              size: 16,
                              color: selected
                                  ? colorScheme.onSecondaryContainer
                                  : colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 6),
                          ],
                          Flexible(
                            child: Text(
                              title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: selected
                                        ? colorScheme.onSecondaryContainer
                                        : colorScheme.onSurface,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: selected
                                  ? colorScheme.onSecondaryContainer
                                  : colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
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

/// Summary of the last removal run: how many came off, what failed and why,
/// and an Undo that restores what was just removed.
class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.results,
    required this.onUndo,
    required this.onDismiss,
  });

  final List<RemovalResult> results;
  final VoidCallback onUndo;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) return const SizedBox.shrink();

    final colorScheme = Theme.of(context).colorScheme;
    final translation = AppLocalizations.of(context)!;

    final ok = results.where((r) => r.isSuccess).length;
    final failed =
        results.where((r) => r.outcome == RemovalOutcome.failed).toList();
    final notReady =
        results.any((r) => r.outcome == RemovalOutcome.shizukuUnavailable);
    final hasProblem = failed.isNotEmpty || notReady;

    final titleText = [
      if (ok > 0) translation.removeResultSuccess(ok),
      if (failed.isNotEmpty) translation.removeResultFailed(failed.length),
      if (ok == 0 && failed.isEmpty && notReady)
        translation.removeResultShizukuNotReady,
    ].join(' · ');

    if (titleText.isEmpty && !hasProblem) return const SizedBox.shrink();

    final fg = hasProblem
        ? colorScheme.onErrorContainer
        : colorScheme.onSecondaryContainer;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      decoration: BoxDecoration(
        color: hasProblem
            ? colorScheme.errorContainer
            : colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                hasProblem
                    ? Icons.error_outline_rounded
                    : Icons.check_circle_rounded,
                color: fg,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  titleText,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700, color: fg),
                ),
              ),
              if (ok > 0)
                TextButton(
                  onPressed: onUndo,
                  child: Text(translation.undoButton),
                ),
              IconButton(
                onPressed: onDismiss,
                icon: Icon(Icons.close_rounded, color: fg),
              ),
            ],
          ),
          if (notReady)
            Padding(
              padding: const EdgeInsets.only(top: 4, right: 8),
              child: Text(translation.removeResultShizukuNotReady,
                  style: TextStyle(color: fg)),
            ),
          for (final r in failed.take(3))
            Padding(
              padding: const EdgeInsets.only(top: 4, right: 8),
              child: Text(
                '${r.appName}: ${r.detail ?? ''}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: fg, fontSize: 12),
              ),
            ),
          if (failed.length > 3)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('+${failed.length - 3}',
                  style: TextStyle(color: fg, fontSize: 12)),
            ),
        ],
      ),
    );
  }
}

class _AppListTile extends StatelessWidget {
  const _AppListTile({
    required this.packageName,
    required this.appName,
    required this.trailing,
    this.removalType,
    this.disabled = false,
  });

  final String packageName;
  final String appName;
  final Widget trailing;
  final String? removalType;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomListTile(
      // Inside the 752dp column; a screen-width gutter would over-inset it.
      horizontalPadding: 8,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: AppIconBox(packageName: packageName),
        title: Text(
          appName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              packageName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  TextStyle(fontSize: 12, color: colorScheme.onSurfaceVariant),
            ),
            if (removalType != null || disabled)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    if (removalType != null)
                      RiskChip(removalType: removalType!),
                    if (disabled) const DisabledChip(),
                  ],
                ),
              ),
          ],
        ),
        trailing: trailing,
      ),
    );
  }
}
