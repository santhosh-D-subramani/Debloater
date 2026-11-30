import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:systemappremover/Features/Home/Child%20Pages/Analyse/analyse_screen.dart';
import 'package:systemappremover/Features/Home/Child%20Pages/History/Model/history_modal.dart';
import 'package:systemappremover/Features/Home/Service/removal_service.dart';
import 'package:systemappremover/Features/Home/home_provider.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

import '../../../../Common/shared_prefs_helper.dart';
import '../../Service/home_filters.dart';
import '../../../../Common/Utils/logger.dart';
import '../../../../Common/Widgets/custom_list_tile.dart';
import '../../../../Common/routes.dart';
import '../../../../Common/utils.dart';
import 'history_provider.dart';
import 'package:systemappremover/Common/Widgets/app_icon_box.dart';
import 'package:systemappremover/Common/Widgets/expressive_empty_state.dart';
import 'package:systemappremover/Common/Widgets/pill_tab_bar.dart';

const _log = AppLogger('HistoryScreen');

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen>
  with SingleTickerProviderStateMixin {
  final Set<String> _selectedPackages = {};
  final Map<String, bool> _isInstalled = {};
  bool _isRefreshingInstallStatus = false;
  Timer? _installRefreshTimer;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final histories = ref.read(copiedHistoryListProvider);
      _scheduleInstalledRefresh(histories);
    });
    _tabController = TabController(vsync: this, length: 2);
  }

  @override
  void dispose() {
    _installRefreshTimer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  void _scheduleInstalledRefresh(List<HistoryModel> histories) {
    _installRefreshTimer?.cancel();
    _installRefreshTimer = Timer(const Duration(milliseconds: 200), () {
      final pkgs = <String>{};
      for (final h in histories) {
        for (final a in h.appList) {
          pkgs.add(a.packageName);
        }
      }
      _refreshInstalledStatus(pkgs.toList());
    });
  }

  Future<void> _refreshInstalledStatus(List<String> packages) async {
    if (!Platform.isAndroid || packages.isEmpty || _isRefreshingInstallStatus) {
      return;
    }

    _isRefreshingInstallStatus = true;
    try {
      // "Installed" here means back on the device and enabled; an uninstalled
      // or disabled app can still be restored from this screen.
      final presence = await RemovalService.presenceOfAll(packages);

      var changed = false;
      for (final e in presence.entries) {
        final installed = e.value == AppPresence.present;
        if (_isInstalled[e.key] != installed) {
          _isInstalled[e.key] = installed;
          changed = true;
        }
      }
      if (changed && mounted) setState(() {});
    } catch (e, st) {
      _log.e('Failed to refresh installed status', e, st);
    } finally {
      _isRefreshingInstallStatus = false;
    }
  }

  void _toggleSelection(String packageName) {
    setState(() {
      if (_selectedPackages.contains(packageName)) {
        _selectedPackages.remove(packageName);
      } else {
        _selectedPackages.add(packageName);
      }
    });
  }

  Future<void> _restoreForPackage(
    BuildContext context,
    String packageName,
    String appName,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final translation = AppLocalizations.of(context)!;
    final systemAppsNotifier = ref.read(systemAppsProvider.notifier);

    try {
      messenger.showSnackBar(
        SnackBar(content: Text(translation.restoringApp(appName))),
      );

      final result = await RemovalService.restore(
        packageName,
        appName,
        context: mounted ? context : null,
      );
      if (!mounted) return;

      // Shizuku wasn't ready: its own sheet already told the user why.
      if (result.outcome == RemovalOutcome.shizukuUnavailable) return;

      if (result.isSuccess) {
        messenger.showSnackBar(
          SnackBar(content: Text(translation.successfullyRestored(appName))),
        );
        setState(() {
          _isInstalled[packageName] = true;
        });
        _refreshHome(systemAppsNotifier);
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text(translation.failedToRestore(appName))),
        );
      }
    } catch (e, st) {
      _log.e('Failed to restore package $packageName', e, st);
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(translation.failedToRestore(appName))),
        );
      }
    }
  }

  /// The Home list is cached, so tell it an app came back.
  void _refreshHome([SystemAppsNotifier? notifier]) {
    try {
      final target = notifier ??
          (mounted ? ref.read(systemAppsProvider.notifier) : null);
      if (target != null) {
        unawaited(target.fetchApps(true, force: true));
      }
    } catch (e, st) {
      _log.e('Failed to trigger home refresh after restore', e, st);
    }
  }

  Future<void> _restoreSelected(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final copiedHistoryList = ref.read(copiedHistoryListProvider);
    final systemAppsNotifier = ref.read(systemAppsProvider.notifier);
    final translation = AppLocalizations.of(context)!;

    try {
      // Collect all uninstalled packages
      final uninstalledPackages = <String>{};
      for (final history in copiedHistoryList) {
        for (final app in history.appList) {
          final isInstalled = _isInstalled[app.packageName] ?? true;
          if (!isInstalled) {
            uninstalledPackages.add(app.packageName);
          }
        }
      }

      // Determine which packages to restore
      final targets = _selectedPackages.isEmpty
          ? uninstalledPackages.toList()
          : _selectedPackages
              .where((pkg) => uninstalledPackages.contains(pkg))
              .toList();

      if (targets.isEmpty) {
        messenger.showSnackBar(
          SnackBar(content: Text(translation.noUninstalledAppsToRestore)),
        );
        return;
      }
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(translation.restoringAppsCount(targets.length))),
      );

      int successCount = 0;
      int failCount = 0;
      final names = <String, String>{
        for (final h in copiedHistoryList)
          for (final a in h.appList) a.packageName: a.appName,
      };

      for (final pkg in targets) {
        if (!mounted) break;
        final result = await RemovalService.restore(pkg, names[pkg] ?? pkg,
            context: mounted ? context : null);
        if (result.outcome == RemovalOutcome.shizukuUnavailable) {
          // Stop instead of showing the same sheet for every remaining app.
          failCount += targets.length - successCount - failCount;
          break;
        }
        if (result.isSuccess) {
          successCount++;
          _isInstalled[pkg] = true;
        } else {
          failCount++;
        }
      }
      if (successCount > 0) _refreshHome(systemAppsNotifier);

      // Clear selection and refresh UI
      if (mounted) {
        setState(() {
          _selectedPackages.clear();
        });
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              translation.restoreComplete(successCount, failCount),
            ),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e, st) {
      _log.e('Failed in _restoreSelected', e, st);
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(translation.unknownError)),
        );
      }
    }
  }

  Widget _buildDeprecationNotice(
    BuildContext context,
    AppLocalizations translation,
    ColorScheme colorScheme,
  ) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.info_outline_rounded,
                color: colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  translation.historyDeprecationNoticeTitle,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                iconSize: 18,
                splashRadius: 16,
                tooltip: translation.cancel,
                onPressed: () {
                  ref
                      .read(SharedPrefsHelper
                          .isHistoryNoticeDismissedPrefProvider
                          .notifier)
                      .update(true);
                },
                icon: Icon(
                  Icons.close_rounded,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Text(
              translation.historyDeprecationNoticeMessage,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.35,
                  ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: FilledButton.tonalIcon(
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
              onPressed: () {
                ref.read(homeFilterOverrideProvider.notifier).state =
                    uninstalledFilter;
                ref.read(homeBottomNavIndexProvider.notifier).state = 0;
              },
              icon: const Icon(Icons.filter_alt_outlined, size: 16),
              label: Text(
                translation.historyDeprecationNoticeAction,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final copiedHistoryList = ref.watch(copiedHistoryListProvider);
    final translation = AppLocalizations.of(context)!;
    final currentTabIndex = ref.watch(currentTabIndexProvider);
    final isNoticeDismissed =
        ref.watch(SharedPrefsHelper.isHistoryNoticeDismissedPrefProvider);

    // Listen for changes in history list
    ref.listen<List<HistoryModel>>(copiedHistoryListProvider, (_, next) {
      _scheduleInstalledRefresh(next);
    });

    // Build uninstalled apps list for Apps tab
    final uninstalledApps = <_UninstalledApp>[];
    final seenPackages = <String>{};

    // Iterate from newest to oldest to get latest occurrence of each package
    for (var i = copiedHistoryList.length - 1; i >= 0; i--) {
      final history = copiedHistoryList[i];
      for (final app in history.appList) {
        if (!seenPackages.contains(app.packageName)) {
          seenPackages.add(app.packageName);

          // Always add to list, but check install status to determine visibility
          final isInstalled = _isInstalled[app.packageName];

          // Only add if NOT installed or if we don't know yet (will refresh soon)
          if (isInstalled == false || isInstalled == null) {
            uninstalledApps.add(_UninstalledApp(
              packageName: app.packageName,
              appName: app.appName.isNotEmpty ? app.appName : app.packageName,
              lastSeenAt: history.copiedTime,
            ));
          }
        }
      }
    }

    // Filter out apps that are confirmed installed in the UI render
    final displayApps = uninstalledApps.where((app) {
      final isInstalled = _isInstalled[app.packageName];
      return isInstalled != true; // Show if false or null
    }).toList();

    Future<void> deleteItem(int index) async {
      await ref.read(copiedHistoryListProvider.notifier).deleteCopiedText(copiedHistoryList[index]);
    }

    void clearAllCopiedTexts() {
      ref.read(copiedHistoryListProvider.notifier).clearCopiedText();
    }

    Future<void> refreshInstalled() async {
      // Re-verify every package from history (an app may have been
      // uninstalled/restored outside the app).
      final allPackages = <String>{};
      for (final h in copiedHistoryList) {
        for (final a in h.appList) {
          allPackages.add(a.packageName);
        }
      }
      await _refreshInstalledStatus(allPackages.toList());
    }

    final colorScheme = Theme.of(context).colorScheme;
    const bottomInset = kBottomNavigationBarHeight;

    return DefaultTabController(
      length: 2,
      child: DefaultTabControllerListener(
        onTabChanged: (int index) {
          debugPrint('tab changed: $index');
          if (mounted) {
            ref.read(currentTabIndexProvider.notifier).state = index;
          }
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: false,
            titleSpacing: 16,
            toolbarHeight: 64,
            title: PillTabBar(
              padding: EdgeInsets.zero,
              maxWidth: 360,
              tabs: [
                Tab(text: translation.historyTitle),
                Tab(text: translation.homeScreenTitle),
              ],
            ),
            actions: [
              if (currentTabIndex == 0)
                IconButton.filledTonal(
                  tooltip: translation.clearAllHistoryTitle,
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(translation.clearAllHistoryTitle),
                        content: Text(translation.clearAllHistoryContent),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: Text(translation.cancel),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                              clearAllCopiedTexts();
                            },
                            child: Text(
                              translation.delete,
                              style: TextStyle(color: colorScheme.error),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.cleaning_services_rounded),
                ),
              const SizedBox(width: 12),
            ],
          ),
          body: SafeArea(
            child: Stack(
              children: [
                // A centered column on wide screens (tablets), like Settings,
                // instead of cards stretched edge to edge.
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 752),
                    child: Column(
                      children: [
                        if (!isNoticeDismissed)
                          _buildDeprecationNotice(
                            context,
                            translation,
                            colorScheme,
                          ),
                        Expanded(
                          child: TabBarView(
                            children: [
                    // Tab 1: History list
                    copiedHistoryList.isEmpty
                        ? ExpressiveEmptyState(
                            icon: Icons.history_rounded,
                            message: translation.noHistoryAvailable,
                          )
                        : Padding(
                            padding: EdgeInsets.only(bottom: bottomInset),
                            child: ListView.builder(
                              padding: const EdgeInsets.all(8),
                              itemCount: copiedHistoryList.length,
                              itemBuilder: (context, index) {
                                final reverseIndex =
                                    copiedHistoryList.length - 1 - index;
                                final historyItem =
                                    copiedHistoryList[reverseIndex];

                                return Container(
                                  constraints:
                                      const BoxConstraints(maxHeight: 300),
                                  child: CustomListTile(
                                    horizontalPadding: 8,
                                    child: Slidable(
                                      closeOnScroll: true,
                                      key: UniqueKey(),
                                      endActionPane: ActionPane(
                                        dismissible: DismissiblePane(
                                          onDismissed: () =>
                                              deleteItem(reverseIndex),
                                        ),
                                        motion: const DrawerMotion(),
                                        children: [
                                          CustomSlidableAction(
                                            backgroundColor:
                                                colorScheme.errorContainer,
                                            foregroundColor:
                                                colorScheme.onErrorContainer,
                                            onPressed: (_) =>
                                                deleteItem(reverseIndex),
                                            child: const Icon(
                                              Icons.delete_rounded,
                                            ),
                                          ),
                                        ],
                                      ),
                                      child: ListTile(
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 8),
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            Routes.analyse,
                                            arguments: AnalyseScreen(
                                                apps: historyItem.appList),
                                          );
                                        },
                                        trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 4),
                                              decoration: BoxDecoration(
                                                color: colorScheme
                                                    .primaryContainer,
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(
                                                '${historyItem.appList.length}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: colorScheme
                                                          .onPrimaryContainer,
                                                    ),
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Icon(
                                                Icons.chevron_right_rounded),
                                          ],
                                        ),
                                        title: Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 8),
                                          child: Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: [
                                              for (final app
                                                  in historyItem.appList)
                                                Tooltip(
                                                  message: app.appName,
                                                  child: AppIconBox(
                                                    packageName:
                                                        app.packageName,
                                                    size: 40,
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        subtitle: Text(
                                          [
                                            Utils.formatDate(historyItem
                                                .copiedTime
                                                .toString()),
                                            if (historyItem.method == 'selected' ||
                                                historyItem.appList.every((a) =>
                                                    _isInstalled[a.packageName] == true))
                                              translation.historyReadyToRemove
                                            else
                                              switch (
                                                  historyItem.removalMethod) {
                                                RemovalMethod.uninstall =>
                                                  translation.uninstall,
                                                RemovalMethod.keepData =>
                                                  translation.keepDataUninstall,
                                                RemovalMethod.disable =>
                                                  translation.disable,
                                              },
                                          ].join(' · '),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                    // Tab 2: Uninstalled apps list
                    displayApps.isEmpty
                        ? RefreshIndicator(
                            color: colorScheme.primary,
                            backgroundColor: colorScheme.surfaceContainerHigh,
                            // Allow refreshing even if the list is empty (an
                            // app may have been uninstalled externally).
                            onRefresh: refreshInstalled,
                            child: SingleChildScrollView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              child: SizedBox(
                                height: MediaQuery.of(context).size.height * 0.7,
                                child: ExpressiveEmptyState(
                                  icon: Icons.restore_from_trash_rounded,
                                  message:
                                      translation.noUninstalledAppsAvailable,
                                ),
                              ),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(bottom: bottomInset),
                            child: RefreshIndicator(
                              color: colorScheme.primary,
                              backgroundColor: colorScheme.surfaceContainerHigh,
                              onRefresh: refreshInstalled,
                              child: ListView.separated(
                                // Ensures pull-to-refresh works on short lists
                                physics: const AlwaysScrollableScrollPhysics(),
                                padding: const EdgeInsets.all(8),
                                itemCount: displayApps.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 8),
                                itemBuilder: (context, index) {
                                  final app = displayApps[index];
                                  final isSelected = _selectedPackages
                                      .contains(app.packageName);

                                  return CustomListTile(
                                    horizontalPadding: 8,
                                    color: isSelected
                                        ? colorScheme.secondaryContainer
                                        : null,
                                    child: ListTile(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 4),
                                      onTap: () =>
                                          _toggleSelection(app.packageName),
                                      leading: AppIconBox(
                                        packageName: app.packageName,
                                      ),
                                      title: Text(app.appName),
                                      subtitle: Text(app.packageName),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          TextButton(
                                            onPressed: () =>
                                                _restoreForPackage(
                                              context,
                                              app.packageName,
                                              app.appName,
                                            ),
                                            child: Text(translation.restore),
                                          ),
                                          Checkbox(
                                            value: isSelected,
                                            onChanged: (_) => _toggleSelection(
                                                app.packageName),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                  ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: currentTabIndex == 1
              ? FloatingActionButton.extended(
                  heroTag: null,
                  onPressed: () => _restoreSelected(context),
                  label: Text(
                    _selectedPackages.isEmpty
                        ? translation.analyseRestoreAllTitle
                        : translation.restoreSelected,
                  ),
                  icon: const Icon(Icons.restore_rounded),
                )
              : null,
        ),
      ),
    );
  }
}

class _UninstalledApp {
  final String packageName;
  final String appName;
  final DateTime? lastSeenAt;

  _UninstalledApp({
    required this.packageName,
    required this.appName,
    this.lastSeenAt,
  });
}

class DefaultTabControllerListener extends StatefulWidget {
  const DefaultTabControllerListener(
      {required this.onTabChanged, required this.child, super.key});

  final ValueChanged<int> onTabChanged;

  final Widget child;

  @override
  State<DefaultTabControllerListener> createState() =>
      _DefaultTabControllerListenerState();
}

class _DefaultTabControllerListenerState
    extends State<DefaultTabControllerListener> {
  TabController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final TabController? defaultTabController =
        DefaultTabController.maybeOf(context);

    assert(() {
      if (defaultTabController == null) {
        throw FlutterError(
          'No DefaultTabController for ${widget.runtimeType}.\n'
          'When creating a ${widget.runtimeType}, you must ensure that there '
          'is a DefaultTabController above the ${widget.runtimeType}.',
        );
      }
      return true;
    }());

    if (defaultTabController != _controller) {
      _controller?.removeListener(_listener);
      _controller = defaultTabController;
      _controller?.addListener(_listener);
    }
  }

  void _listener() {
    final TabController? controller = _controller;

    if (controller == null || controller.indexIsChanging) {
      return;
    }

    widget.onTabChanged(controller.index);
  }

  @override
  void dispose() {
    _controller?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
