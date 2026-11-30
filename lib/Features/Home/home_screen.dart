import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:device_apps_ng/device_apps_ng.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:once/once.dart';
import 'package:systemappremover/Common/Utils/colorscheme_extention.dart';
import 'package:systemappremover/Common/Utils/mediaquery_extentions.dart';
import 'package:systemappremover/Common/Widgets/custom_list_tile.dart';
import 'package:systemappremover/Features/Home/Child%20Pages/Analyse/analyse_screen.dart';
import 'package:systemappremover/Features/Home/Widget/initial_tutorial.dart';
import 'package:systemappremover/Features/Settings/settings_screen.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

import '../../Common/Widgets/initial_warning_widget.dart';
import '../../Common/Widgets/non_recommended_warning_dialog.dart';
import '../../Common/routes.dart';
import '../../Common/shared_prefs_helper.dart';
import '../../Common/utils.dart';
import '../Notification/notification_provider.dart';
import 'Widget/app_details_sheet.dart';
import '../../Common/Utils/logger.dart';
import 'Widget/home_tour.dart';
import 'Child Pages/History/Model/apps_modal.dart';
import 'Child Pages/History/history_provider.dart';
import 'Child Pages/History/history_screen.dart';
import 'home_provider.dart';
import 'package:systemappremover/Common/Widgets/app_loader.dart';
import 'package:systemappremover/Common/Widgets/adaptive_sheet.dart';
import 'package:systemappremover/Common/Widgets/risk_chip.dart';
import 'package:systemappremover/Common/Widgets/shizuku_status_banner.dart';
import 'package:systemappremover/Common/Widgets/expressive_empty_state.dart';
import 'package:systemappremover/Common/Widgets/manufacturer_protected_banner.dart';
import 'package:systemappremover/Features/Home/Service/home_filters.dart';
import 'package:systemappremover/Features/Home/Service/removal_service.dart';
import 'package:systemappremover/Features/Home/Widget/filter_sort_sheet.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with AutomaticKeepAliveClientMixin<HomeScreen>, WidgetsBindingObserver {
  @override
  bool get wantKeepAlive => true;
  int currentPageIndex = 0;
  bool isSearching = false;
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  String searchQuery = '';
  final List<String> filterOptions = [
    'All',
    'Recommended',
    'Advanced',
    'Expert',
    'Unsafe',
    'CantUninstall',
    'Unknown',
  ];

// currently selected filters (default to All)
  Set<String> selectedFilters = {'All'};
  late final ScrollController scrollController;

  // StreamSubscription? _appsChangeSub;
  // Timer? _appsChangeDebounce;
  Future<void> initialLoad() async {
    log('_initialLoad called from ${StackTrace.current.toString().split('\n')[1]}');
    if (!mounted) return;
    final loadingNotifier = ref.read(isLoadingProvider.notifier);
    final systemAppsNotifier = ref.read(systemAppsProvider.notifier);
    loadingNotifier.state = true;
    try {
      // fetchApps may throw; await to propagate errors here
      await systemAppsNotifier.fetchApps(true);
    } catch (e, st) {
      const AppLogger('HomeScreen').e('fetchApps failed in initialLoad', e, st);
    } finally {
      // ensure loader cleared and only when widget still mounted
      if (mounted) {
        loadingNotifier.state = false;
      }
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    debugPrint('NAVDBG Home init ${identityHashCode(this)}'); // NAVDBG
    WidgetsBinding.instance.addPostFrameCallback((_) => _runStartupPrompts());

    if (Platform.isAndroid) {
      Utils.checkShizukuStatus();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        initialLoad();
      });
    }
    scrollController = ScrollController();
    scrollController.addListener(() {
      // small threshold to avoid jitter
      if (!scrollController.hasClients) {
        return;
      }
      final direction = scrollController.position.userScrollDirection;
      if (direction == ScrollDirection.reverse) {
        ref.read(bottomNavVisibleProvider.notifier).state = false;
      } else if (direction == ScrollDirection.forward) {
        ref.read(bottomNavVisibleProvider.notifier).state = true;
      }
    });
    searchController.addListener(() {
      if (!mounted) return;
      final q = searchController.text;
      if (q != searchQuery) {
        setState(() {
          searchQuery = q;
        });
      }
    });
  }

// @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     super.didChangeAppLifecycleState(state);
//     if (state == AppLifecycleState.resumed) {
//       // The user just came back to the app (possibly after uninstalling something)
//       // Debounce slightly to ensure system is ready
//       _appsChangeDebounce?.cancel();
//       _appsChangeDebounce = Timer(const Duration(milliseconds: 500), () async {
//         if(mounted) await initialLoad();
//       });
//     }
//   }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    debugPrint('NAVDBG Home dispose ${identityHashCode(this)}'); // NAVDBG
    searchController.dispose();
    searchFocusNode.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !mounted) return;
    // The user may have just been in Shizuku fixing it; re-check.
    ref.invalidate(shizukuStatusProvider);
    if (Platform.isAndroid) {
      Utils.checkShizukuStatus();
    }
  }

  /// Prompts shown when Home first opens, one at a time and in order so they
  /// never stack: on the very first launch the walkthrough and then the safety
  /// warning (nothing else); on later launches the weekly update check and
  /// the ad-block check. The warning is also available from Settings.
  /// Runs the Home tour once the first app row is on screen (the list may still
  /// be loading). Only meaningful on the Home tab.
  Future<void> _runHomeTour() async {
    if (!mounted) return;
    if (currentPageIndex != 0) {
      ref.read(homeBottomNavIndexProvider.notifier).state = 0;
      setState(() => currentPageIndex = 0);
    }
    ref.read(bottomNavVisibleProvider.notifier).state = true;
    for (var i = 0;
        i < 20 && mounted && TourKeys.firstAppKey.currentContext == null;
        i++) {
      await Future.delayed(const Duration(milliseconds: 500));
    }
    if (!mounted) return;
    showHomeTour(context);
  }

  Future<void> _runStartupPrompts() async {
    if (!mounted) return;
    try {
      final ranTutorial =
          await Once.runOnce<dynamic>('Tutorial', callback: () async {
        if (!mounted) return true;
        await Navigator.pushNamed(context, Routes.initialTutorial,
            arguments: InitialTutorial(enableClose: false));
        return true;
      });
      final isFirstLaunch = ranTutorial == true;
      if (!mounted) return;

      if (!SharedPrefsHelper.isWarningDismissed) {
        if (!mounted) return;
        await showAdaptiveSheet<void>(
          context: context,
          builder: (_) => const InitialWarningWidget(),
        );
      }
      if (!mounted) return;

      if (isFirstLaunch) {
        await Once.runOnce<dynamic>(TourFlags.home, callback: () async {
          await _runHomeTour();
          return true;
        });
        return;
      }
      // Existing users get the tours only if they ask for them in Settings.
      Once.runOnce<dynamic>(TourFlags.home, callback: () => true);
      Once.runOnce<dynamic>(TourFlags.selection, callback: () => true);
    } catch (e, st) {
      const AppLogger('StartupPrompts').e('_runStartupPrompts error', e, st);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    var translation = AppLocalizations.of(context);
    final bottomNavVisible = ref.watch(bottomNavVisibleProvider);

    ref.listen(systemAppsProvider, (_, apps) {
      if (selectedFilters.contains(disabledFilter) &&
          apps.every((a) => a.enabled)) {
        setState(() => selectedFilters = {'All'});
      }
    });

    ref.listen(uninstalledAppsProvider, (_, uninstalledApps) {
      if (selectedFilters.contains(uninstalledFilter) &&
          uninstalledApps.isEmpty) {
        setState(() => selectedFilters = {'All'});
      }
    });

    ref.listen<bool>(homeTourRequestProvider, (previous, requested) {
      if (!requested) return;
      ref.read(homeTourRequestProvider.notifier).state = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => _runHomeTour());
    });

    ref.listen<int>(homeBottomNavIndexProvider, (prev, next) {
      if (currentPageIndex != next) {
        setState(() => currentPageIndex = next);
      }
    });

    ref.listen<String?>(homeFilterOverrideProvider, (prev, next) {
      if (next != null) {
        setState(() {
          selectedFilters = {next};
        });
        ref.read(homeFilterOverrideProvider.notifier).state = null;
      }
    });

    final windowSize = context.windowSize;
    final page = <Widget>[
      _buildHomePage(context, windowSize),
      HistoryScreen(),
      SettingsScreen()
    ][currentPageIndex];

    if (windowSize != WindowSize.compact) {
      return Scaffold(
        // Each page's own Scaffold makes room for the keyboard; doing it here
        // as well would squeeze the rail.
        resizeToAvoidBottomInset: false,
        body: Row(
          children: [
            _buildNavigationRail(context, translation!),
            Expanded(
              // The rail already keeps clear of a side inset (e.g. a camera
              // cutout in landscape), so the page shouldn't pad for it too.
              child: Builder(builder: (context) {
                final isLtr = Directionality.of(context) == TextDirection.ltr;
                return MediaQuery.removePadding(
                  context: context,
                  removeLeft: isLtr,
                  removeRight: !isLtr,
                  child: page,
                );
              }),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          height: bottomNavVisible ? kBottomNavigationBarHeight : 0,
          // Clip the child so it doesn't draw when height is 0
          child: ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: bottomNavVisible ? 1.0 : 0.0,
              child: NavigationBar(
                onDestinationSelected: (int index) {
                  ref.read(homeBottomNavIndexProvider.notifier).state = index;
                  setState(() => currentPageIndex = index);
                },
                indicatorColor: context.inversePrimaryColor,
                selectedIndex: currentPageIndex,
                destinations: <Widget>[
                  NavigationDestination(
                      selectedIcon: Icon(Icons.home),
                      icon: Icon(Icons.home_outlined),
                      label: translation!.home),
                  NavigationDestination(
                      key: TourKeys.restoreNavKey,
                      icon: Icon(Icons.history),
                      label: translation.restore),
                  NavigationDestination(
                      icon: Icon(Icons.settings),
                      label: translation.settingsTitle),
                ],
              ),
            ),
          ),
        ),
      ),
      body: page,
    );
  }

  /// Tablets and other wide windows: the tabs as a rail on the side. A bottom
  /// bar would spread three items across the whole width and take height a
  /// landscape screen can't spare.
  Widget _buildNavigationRail(
      BuildContext context, AppLocalizations translation) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavigationRail(
      selectedIndex: currentPageIndex,
      onDestinationSelected: (int index) {
        ref.read(homeBottomNavIndexProvider.notifier).state = index;
        setState(() => currentPageIndex = index);
      },
      labelType: NavigationRailLabelType.all,
      // Very short windows (split screen) scroll the tabs rather than clip them.
      scrollable: true,
      backgroundColor: colorScheme.surfaceContainer,
      indicatorColor: context.inversePrimaryColor,
      leading: ColorFiltered(
        colorFilter: ColorFilter.mode(colorScheme.primary, BlendMode.srcATop),
        child: Image.asset('assets/logo.png', width: 56, height: 56),
      ),
      destinations: <NavigationRailDestination>[
        NavigationRailDestination(
            selectedIcon: const Icon(Icons.home),
            icon: const Icon(Icons.home_outlined),
            label: Text(translation.home)),
        NavigationRailDestination(
            icon: KeyedSubtree(
                key: TourKeys.restoreNavKey, child: const Icon(Icons.history)),
            label: Text(translation.restore)),
        NavigationRailDestination(
            icon: const Icon(Icons.settings),
            label: Text(translation.settingsTitle)),
      ],
    );
  }

  /// The Home tab. Phones and medium widths keep the filter pills under the
  /// app bar; expanded widths move them into a side pane (with the banner ad
  /// at its foot), leaving the full height to the app grid.
  Widget _buildHomePage(BuildContext context, WindowSize windowSize) {
    final list = AppCategoryListView(
      key: ValueKey('$searchQuery|${selectedFilters.join(",")}'),
      provider: systemAppsProvider,
      selectionProvider: systemAppsSelectionProvider,
      searchQuery: searchQuery,
      scrollController: scrollController,
      selectedFilters: selectedFilters,
    );
    switch (windowSize) {
      case WindowSize.compact:
        return Scaffold(appBar: buildAppBar(context), body: list);
      case WindowSize.medium:
        return Scaffold(
          appBar: buildAppBar(context),
          body: list,
        );
      case WindowSize.expanded:
        return Scaffold(
          appBar: buildAppBar(context, showFilterBar: false),
          body: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 320,
                child: _buildFilterPane(context),
              ),
              Expanded(child: list),
            ],
          ),
        );
    }
  }

  /// How many of [apps] or [uninstalledApps] the filter [option] matches.
  int _countFor(String option, List<Application> apps,
      List<Application> uninstalledApps, Map<String, String> uadMap) {
    if (option == 'All') return apps.length;
    if (option == disabledFilter) return apps.where((a) => !a.enabled).length;
    if (option == uninstalledFilter) return uninstalledApps.length;
    if (option == 'Unknown') {
      return apps.where((a) => uadMap[a.packageName] == null).length;
    }
    return apps.where((a) => uadMap[a.packageName] == option).length;
  }

  /// The filter options on offer. Disabled and Uninstalled only exist while
  /// something matches them, right after All.
  List<String> _visibleFilters(
          List<Application> apps, List<Application> uninstalledApps) =>
      [
        filterOptions.first,
        if (apps.any((a) => !a.enabled)) disabledFilter,
        if (uninstalledApps.isNotEmpty) uninstalledFilter,
        ...filterOptions.skip(1),
      ];

  /// Recommended apps still enabled; ones already disabled don't need removing.
  int _recommendedCount(List<Application> apps, Map<String, String> uadMap) =>
      apps
          .where((a) => a.enabled && uadMap[a.packageName] == 'Recommended')
          .length;

  void _toggleFilter(String option) {
    // Clear selection when changing view filters to avoid mixing modes
    ref.read(systemAppsSelectionProvider.notifier).state = [];
    setState(() {
      if (option == 'All' ||
          option == disabledFilter ||
          option == uninstalledFilter) {
        // All, Disabled, and Uninstalled are views of their own:
        // selecting either clears the other pills
        selectedFilters = {option};
      } else {
        // toggle other options
        if (selectedFilters.contains(option)) {
          selectedFilters.remove(option);
        } else {
          selectedFilters.add(option);
        }
        // a risk pill replaces All / Disabled / Uninstalled
        selectedFilters.remove('All');
        selectedFilters.remove(disabledFilter);
        selectedFilters.remove(uninstalledFilter);
        // if none selected, revert to All
        if (selectedFilters.isEmpty) {
          selectedFilters = {'All'};
        }
      }
    });
  }

  /// Expanded widths: the filters as a vertical list beside the grid, with the
  /// banner ad pinned to the bottom of the pane.
  Widget _buildFilterPane(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final apps = ref.watch(systemAppsProvider);
    final uninstalledApps = ref.watch(uninstalledAppsProvider);
    final uadMap = ref.watch(uadRemovalMapProvider);
    final recommendedCount = _recommendedCount(apps, uadMap);
    return SafeArea(
      top: false,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              children: [
                if (recommendedCount > 0)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Row(
                      children: [
                        Icon(Icons.shield_rounded,
                            size: 18, color: colorScheme.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            translation
                                .homeScreenRecommendedCount(recommendedCount),
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                for (final option in _visibleFilters(apps, uninstalledApps))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: _FilterPaneTile(
                      label: getFilterOptionLabel(option, translation),
                      count: _countFor(option, apps, uninstalledApps, uadMap),
                      selected: selectedFilters.contains(option),
                      leading: option == 'All' ||
                              option == disabledFilter ||
                              option == uninstalledFilter
                          ? null
                          : riskColor(option, colorScheme),
                      icon: option == 'All'
                          ? Icons.layers_rounded
                          : option == disabledFilter
                              ? Icons.pause_circle_rounded
                              : option == uninstalledFilter
                                  ? Icons.restore_from_trash_rounded
                                  : null,
                      onTap: () => _toggleFilter(option),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget buildAppBar(BuildContext context,
      {bool showFilterBar = true}) {
    var translation = AppLocalizations.of(context);
    final apps = ref.watch(systemAppsProvider);
    final uninstalledApps = ref.watch(uninstalledAppsProvider);
    final appsCount = apps.length;
    final isLoading = ref.watch(isLoadingProvider);
    final uadMap = ref.watch(uadRemovalMapProvider);
    final recommendedCount = _recommendedCount(apps, uadMap);
    final visibleFilters = _visibleFilters(apps, uninstalledApps);
    final colorScheme = Theme.of(context).colorScheme;
    return AppBar(
      automaticallyImplyLeading: false,
      // Wide layouts start the title next to the rail, as M3 does past compact.
      centerTitle: context.windowSize == WindowSize.compact,
      // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: isSearching
          ? SizedBox(
              height: 44,
              child: TextField(
                controller: searchController,
                focusNode: searchFocusNode,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: translation!.searchApps,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.backspace),
                          onPressed: () {
                            // Clear only the search query and keep selection intact
                            searchController.clear();
                            if (mounted) {
                              setState(() {
                                searchQuery = '';
                              });
                            }
                          },
                        )
                      : null,
                ),
                onSubmitted: (_) {
                  // keep focus behaviour light; do not block UI
                  searchFocusNode.unfocus();
                },
                onChanged: (val) {
                  // already handled by controller listener; keep this to be explicit
                  if (mounted) {
                    setState(() {
                      searchQuery = val;
                    });
                  }
                },
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    isLoading
                        ? '${translation!.homeScreenTitle}: '
                        : uninstalledApps.isEmpty
                            ? '${translation!.homeScreenTitle}: $appsCount'
                            : '${translation!.homeScreenTitle}: ${translation.homeScreenAppsWithUninstalled(appsCount, uninstalledApps.length)}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (isLoading) ...[
                  const SizedBox(width: 8),
                  const AppLoader(size: 24),
                ],
              ],
            ),

      actions: [
        IconButton(
          key: TourKeys.searchKey,
          icon: Icon(isSearching ? Icons.search_off_rounded : Icons.search),
          onPressed: () {
            if (isSearching) {
              // cancel search without touching selection
              searchController.clear();
              searchFocusNode.unfocus();
              setState(() {
                isSearching = false;
                searchQuery = '';
              });
            } else {
              setState(() {
                isSearching = true;
              });
              // request focus after frame
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) searchFocusNode.requestFocus();
              });
            }
          },
        ),
        // Only shown while there is a live announcement (Remote Config), so the
        // app bar stays uncluttered the rest of the time.
        if (ref
            .watch(notificationProvider.select((n) => n.hasActiveNotification)))
          IconButton(
            tooltip: translation.notificationsTitle,
            icon: Badge(
              smallSize: 8,
              isLabelVisible:
                  ref.watch(notificationProvider.select((n) => n.isUnread)),
              child: const Icon(Icons.notifications_none_rounded),
            ),
            onPressed: () => Navigator.pushNamed(context, Routes.notification),
          ),
        IconButton(
          tooltip: translation.filterSheetTitle,
          icon: Badge(
            smallSize: 8,
            isLabelVisible: homeFilterSortIsActive(
                ref.watch(sourceFilterProvider), ref.watch(homeSortProvider)),
            child: const Icon(Icons.tune_rounded),
          ),
          onPressed: () => showFilterSortSheet(context),
        ),
        // IconButton.filledTonal(
        //     onPressed: () {
        //       Navigator.pushNamed(context, Routes.settings);
        //     },
        //     icon: Icon(Icons.settings)),
        IconButton.filledTonal(
            onPressed: () async {
              if (!mounted) return;
              final loadingNotifier = ref.read(isLoadingProvider.notifier);
              final systemAppsNotifier = ref.read(systemAppsProvider.notifier);
              loadingNotifier.state = true;
              try {
                // fetchApps may throw; await to propagate errors here
                await systemAppsNotifier.fetchApps(true, force: true);
              } catch (e, st) {
                const AppLogger('HomeScreen').e('Manual refresh failed', e, st);
              } finally {
                // ensure loader cleared and only when widget still mounted
                if (mounted) {
                  loadingNotifier.state = false;
                }
              }
            },
            icon: Icon(Icons.refresh_rounded)),
      ],
      bottom: !showFilterBar
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(84.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isSearching && recommendedCount > 0)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 6.0),
                      child: Row(
                        children: [
                          Icon(Icons.shield_rounded,
                              size: 14, color: colorScheme.primary),
                          const SizedBox(width: 6),
                          Text(
                            translation
                                .homeScreenRecommendedCount(recommendedCount),
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(
                    height: 44,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      children: visibleFilters.map((option) {
                        final isSelected = selectedFilters.contains(option);
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: _FilterPill(
                            label: getFilterOptionLabel(option, translation),
                            count: _countFor(
                                option, apps, uninstalledApps, uadMap),
                            selected: isSelected,
                            leading: option == 'All' ||
                                    option == disabledFilter ||
                                    option == uninstalledFilter
                                ? null
                                : riskColor(option, colorScheme),
                            icon: option == 'All'
                                ? Icons.layers_rounded
                                : option == disabledFilter
                                    ? Icons.pause_circle_rounded
                                    : option == uninstalledFilter
                                        ? Icons.restore_from_trash_rounded
                                        : null,
                            onTap: () => _toggleFilter(option),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

/// A pill-shaped, Material 3 Expressive filter chip with a leading
/// category dot/icon and a trailing count badge.
class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
    this.leading,
    this.icon,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final Color? leading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final fg = selected ? colorScheme.onPrimary : colorScheme.onSurface;
    return Material(
      color: selected ? colorScheme.primary : colorScheme.surfaceContainerHigh,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) Icon(icon, size: 16, color: fg),
              if (leading != null)
                Container(
                  width: 8,
                  height: 8,
                  decoration:
                      BoxDecoration(color: leading, shape: BoxShape.circle),
                ),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: fg,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: fg.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$count',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: fg,
                        fontWeight: FontWeight.w700,
                        fontSize: 10,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The side-pane version of [_FilterPill] (expanded widths): a full-width
/// row shaped like a navigation drawer item, count at the end.
class _FilterPaneTile extends StatelessWidget {
  const _FilterPaneTile({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
    this.leading,
    this.icon,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final Color? leading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final fg = selected ? colorScheme.onPrimary : colorScheme.onSurface;
    return Material(
      color: selected ? colorScheme.primary : Colors.transparent,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 20,
                  child: Center(
                    child: icon != null
                        ? Icon(icon, size: 18, color: fg)
                        : Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                                color: leading, shape: BoxShape.circle),
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      color: fg,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: fg.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$count',
                    style: textTheme.labelMedium?.copyWith(
                      color: fg,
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

/// Columns in the wide-screen app grid for a list area [width] dp wide: as
/// many as fit at >= 320dp per cell (a phone-width card), at most 4.
int appGridColumns(double width) =>
    ((width - 2 * _gridEdgePadding) / 320).floor().clamp(1, 4);

/// Space at the grid's left/right edge; each card adds 4dp of its own, so the
/// cards sit 8dp from the edges and 8dp apart.
const double _gridEdgePadding = 4;

class AppCategoryListView extends ConsumerStatefulWidget {
  final StateNotifierProvider<dynamic, List<Application>> provider;
  final StateProvider<List<Application>> selectionProvider;
  final String searchQuery;
  final ScrollController? scrollController;
  final Set<String> selectedFilters;

  const AppCategoryListView({
    super.key,
    required this.provider,
    required this.selectionProvider,
    this.searchQuery = '',
    this.scrollController,
    this.selectedFilters = const {'All'},
  });

  @override
  ConsumerState createState() => _AppCategoryListViewState();
}

class _AppCategoryListViewState extends ConsumerState<AppCategoryListView> {
  late final ScrollController _controller;
  bool _controllerIsOwned = false;

  @override
  void initState() {
    super.initState();
    if (widget.scrollController != null) {
      _controller = widget.scrollController!;
      _controllerIsOwned = false;
    } else {
      _controller = ScrollController();
      _controllerIsOwned = true;
    }
  }

  @override
  void dispose() {
    if (_controllerIsOwned) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uninstalledApps = ref.watch(uninstalledAppsProvider);
    final isUninstalledView =
        widget.selectedFilters.contains(uninstalledFilter);
    final apps =
        isUninstalledView ? uninstalledApps : ref.watch(widget.provider);
    final isLoading = ref.watch(isLoadingProvider);
    final appsLoadError = ref.watch(appsLoadErrorProvider);
    final selectedApps = ref.watch(widget.selectionProvider);
    var translation = AppLocalizations.of(context);
    // package -> removal category; empty until the UAD list has loaded.
    final uadMap = ref.watch(uadRemovalMapProvider);

    // A new list every time: the provider's own list must never be sorted.
    final List<Application> displayedApps = filterAndSortApps(
      apps: apps,
      removalMap: uadMap,
      sourceMap: ref.watch(uadSourceMapProvider),
      riskFilters: widget.selectedFilters,
      sourceFilter: ref.watch(sourceFilterProvider),
      sort: ref.watch(homeSortProvider),
      query: widget.searchQuery,
    );
    final isSelectionMode = selectedApps.isNotEmpty;
    final isSasukeDay = ref.watch(isTodaySasukeDayProvider);
    final isGrid = context.windowSize != WindowSize.compact;

    Widget buildEmptyOrErrorState() {
      if (appsLoadError != null && !isUninstalledView) {
        return ExpressiveEmptyState(
          icon: Icons.sync_problem_rounded,
          message: appsLoadError == 'timeout'
              ? 'Loading apps timed out. Tap retry to reload.'
              : 'Unable to load installed apps. Tap retry to reload.',
          action: FilledButton.icon(
            onPressed: () => ref
                .read(systemAppsProvider.notifier)
                .fetchApps(true, force: true),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Retry'),
          ),
        );
      }
      if (widget.selectedFilters.contains('CantUninstall')) {
        return ExpressiveEmptyState(
          icon: Icons.shield_outlined,
          message: translation!.noCantUninstallAppsFound,
        );
      }
      return ExpressiveEmptyState(
        icon: isUninstalledView
            ? Icons.restore_from_trash_rounded
            : Icons.search_off_rounded,
        message: isUninstalledView
            ? (widget.searchQuery.isNotEmpty
                ? translation!.noUninstalledAppsFound
                : translation!.noUninstalledAppsAvailable)
            : translation!.noAppsMatch,
      );
    }

    return Scaffold(
      floatingActionButton: Padding(
        padding: EdgeInsets.zero,
        child: SizedBox(
          height: 56,
          width: 56,
          child: Stack(
            children: [
              if (isSasukeDay)
                Tooltip(
                  message: 'Sasuke BirthDay',
                  child: Transform.translate(
                      offset: Offset(0, -30),
                      child: Image.asset('assets/easter_egg/sasuke.png')),
                ),
              Tooltip(
                message: translation!.scrollToTop,
                child: FloatingActionButton(
                  heroTag: null,
                  onPressed: () {
                    if (_controller.hasClients) {
                      final position = _controller.position.minScrollExtent;
                      _controller.animateTo(
                        position,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                      );
                      Future.delayed(const Duration(milliseconds: 900), () {
                        if (mounted) {
                          ref.read(bottomNavVisibleProvider.notifier).state =
                              true;
                        }
                      });
                    }
                  },
                  child: Icon(Icons.arrow_upward_rounded),
                ),
              )
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            isLoading
                ? const Center(
                    child: AppLoader(),
                  )
                : Column(
                    children: [
                      const ShizukuStatusBanner(),
                      if (widget.selectedFilters.contains('CantUninstall'))
                        const ManufacturerProtectedBanner(),
                      if (isGrid)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12.0),
                            child: displayedApps.isEmpty
                                ? buildEmptyOrErrorState()
                                : _buildGrid(displayedApps, selectedApps,
                                    isSelectionMode, uadMap,
                                    isUninstalled: isUninstalledView),
                          ),
                        )
                      else
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              // breathing room below the filter pills
                              top: 12.0,
                              left: 8.0,
                              right: 8.0,
                              // bottom: shouldDisableAds ? kBottomNavigationBarHeight : 0,
                            ),
                            child: Center(
                              child: CustomListTile(
                                topPadding: 0,
                                color: Colors.transparent,
                                child: displayedApps.isEmpty
                                    ? buildEmptyOrErrorState()
                                    : RefreshIndicator(
                                        onRefresh: () => ref
                                            .read(systemAppsProvider.notifier)
                                            .fetchApps(true, force: true),
                                        child: ListView.builder(
                                          controller: _controller,
                                          physics:
                                              const AlwaysScrollableScrollPhysics(),
                                          itemCount: displayedApps.length,
                                          itemBuilder: (context, index) =>
                                              _buildCard(
                                                  displayedApps[index],
                                                  index,
                                                  selectedApps,
                                                  isSelectionMode,
                                                  uadMap,
                                                  isUninstalled:
                                                      isUninstalledView),
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
          ],
        ),
      ),
      bottomNavigationBar: isSelectionMode
          ? buildSelectionBottomAppBar(
              context,
              selectedApps,
              translation,
              displayedApps,
              uadMap,
              isUninstalledView: isUninstalledView,
            )
          : null,
    );
  }

  /// Wide screens: the apps as a grid of phone-width cards, built a row at a
  /// time so each row sizes to its tallest card.
  Widget _buildGrid(
    List<Application> apps,
    List<Application> selectedApps,
    bool isSelectionMode,
    Map<String, String> uadMap, {
    bool isUninstalled = false,
  }) {
    return LayoutBuilder(builder: (context, constraints) {
      final columns = appGridColumns(constraints.maxWidth);
      return RefreshIndicator(
        onRefresh: () =>
            ref.read(systemAppsProvider.notifier).fetchApps(true, force: true),
        child: ListView.builder(
          controller: _controller,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: _gridEdgePadding),
          itemCount: (apps.length / columns).ceil(),
          itemBuilder: (context, row) {
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var column = 0; column < columns; column++)
                    Expanded(
                      child: row * columns + column < apps.length
                          ? _buildCard(
                              apps[row * columns + column],
                              row * columns + column,
                              selectedApps,
                              isSelectionMode,
                              uadMap,
                              inGrid: true,
                              isUninstalled: isUninstalled,
                            )
                          : const SizedBox.shrink(),
                    ),
                ],
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildCard(
    Application app,
    int index,
    List<Application> selectedApps,
    bool isSelectionMode,
    Map<String, String> uadMap, {
    bool inGrid = false,
    bool isUninstalled = false,
  }) {
    final removalType = uadMap[app.packageName];
    return _AppCard(
      key: index == 0 ? TourKeys.firstAppKey : null,
      app: app,
      isSelected: selectedApps.contains(app),
      isSelectionMode: isSelectionMode,
      isUninstalled: isUninstalled,
      removalType: removalType,
      inGrid: inGrid,
      onLongPress: () => _toggleSelection(app, removalType),
      onTap: () => _toggleSelection(app, removalType),
      onRestore: () => _restoreSingle(app),
      onDetails: () => showAppDetailsSheet(
        context,
        app,
        removalType,
        onRemove: () => _openReview([app]),
      ),
    );
  }

  /// Tapping (or long-pressing) an app adds it to / removes it from the
  /// selection. Apps Android won't let anyone uninstall can't be selected.
  void _toggleSelection(Application app, String? removalType) {
    final selected = ref.read(widget.selectionProvider);
    if (selected.contains(app)) {
      ref.read(widget.selectionProvider.notifier).state =
          selected.where((a) => a != app).toList();
      return;
    }
    final isUninstalledView =
        widget.selectedFilters.contains(uninstalledFilter);
    if (!isUninstalledView && removalType == 'CantUninstall') {
      final translation = AppLocalizations.of(context)!;
      Utils.showSnackBar(context, translation.cantRemoveApp(app.appName));
      return;
    }
    ref.read(widget.selectionProvider.notifier).state = [...selected, app];
    if (!isUninstalledView) {
      _maybeShowSelectionTour();
    }
  }

  Future<void> _restoreSingle(Application app) async {
    final translation = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final systemAppsNotifier = ref.read(systemAppsProvider.notifier);

    messenger.showSnackBar(
      SnackBar(content: Text(translation.restoringApp(app.appName))),
    );

    final result = await RemovalService.restore(
      app.packageName,
      app.appName,
      context: mounted ? context : null,
    );
    if (!mounted) return;
    if (result.outcome == RemovalOutcome.shizukuUnavailable) return;

    if (result.isSuccess) {
      messenger.showSnackBar(
        SnackBar(content: Text(translation.successfullyRestored(app.appName))),
      );
      systemAppsNotifier.fetchApps(true, force: true);
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(translation.failedToRestore(app.appName))),
      );
    }
  }

  Future<void> _restoreSelected(List<Application> selectedApps) async {
    final translation = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final targets = List<Application>.from(selectedApps);
    if (targets.isEmpty) return;

    final systemAppsNotifier = ref.read(systemAppsProvider.notifier);
    final selectionNotifier = ref.read(widget.selectionProvider.notifier);

    messenger.showSnackBar(
      SnackBar(content: Text(translation.restoringAppsCount(targets.length))),
    );

    int successCount = 0;
    int failCount = 0;

    for (final app in targets) {
      if (!mounted) break;
      final result = await RemovalService.restore(
        app.packageName,
        app.appName,
        context: mounted ? context : null,
      );
      if (result.outcome == RemovalOutcome.shizukuUnavailable) {
        failCount += targets.length - successCount - failCount;
        break;
      }
      if (result.isSuccess) {
        successCount++;
      } else {
        failCount++;
      }
    }

    if (!mounted) return;

    if (successCount > 0) {
      systemAppsNotifier.fetchApps(true, force: true);
    }

    if (selectionNotifier.mounted) {
      selectionNotifier.state = [];
    }

    if (mounted) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(translation.restoreComplete(successCount, failCount)),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  /// The first time apps are selected, point out the Review & Remove button.
  void _maybeShowSelectionTour() {
    Once.runOnce<dynamic>(TourFlags.selection, callback: () {
      Future.delayed(const Duration(milliseconds: 700), () {
        if (!mounted || ref.read(widget.selectionProvider).isEmpty) return;
        showSelectionTour(context);
      });
      return true;
    });
  }

  /// True while a Review & Remove is being opened (from tap to the pushed
  /// route being popped). Guards against a second tap - e.g. one landing
  /// before the interstitial ad appears - pushing a second Review screen for
  /// the same selection, which could let the same apps be removed twice.
  bool _openingReview = false;

  /// Opens the Review & Remove screen for the current selection (behind the
  /// interstitial for non-premium users), then clears the selection.
  void _openReview(List<Application> selectedApps) async {
    if (!mounted) return;
    if (_openingReview) return;
    _openingReview = true;
    final selectionNotifier = ref.read(widget.selectionProvider.notifier);
    final uadMap = ref.read(uadRemovalMapProvider);

    // Filter out any non-removable system protected packages
    final removableApps = selectedApps
        .where((app) => uadMap[app.packageName] != 'CantUninstall')
        .toList();
    if (removableApps.isEmpty) {
      _openingReview = false;
      return;
    }

    // 1. Guard against any non-recommended apps BEFORE showing any ad
    final nonRecommendedApps = removableApps
        .where((app) => uadMap[app.packageName] != 'Recommended')
        .toList();

    if (nonRecommendedApps.isNotEmpty &&
        !SharedPrefsHelper.isNonRecommendedWarningDismissed) {
      final confirmed = await showNonRecommendedWarningDialog(
        context,
        nonRecommendedApps: nonRecommendedApps,
        allSelectedApps: selectedApps,
        uadMap: uadMap,
      );
      if (!mounted) {
        _openingReview = false;
        return;
      }
      if (confirmed != true) {
        // User opted to cancel and review selection: abort, no ad shown
        _openingReview = false;
        return;
      }
    }

    Future<void> go() async {
      try {
        if (!mounted) return;
        final apps = selectedApps
            .map((app) => AppsModel(app.appName, app.packageName))
            .toList();
        final historyNotifier = ref.read(copiedHistoryListProvider.notifier);
        selectionNotifier.state = [];
        // Preserve selected apps in history so users never lose their curated selection
        // even if they leave the Review & Remove screen without deleting.
        unawaited(historyNotifier.addSelectionRecord(apps));
        await Navigator.pushNamed(
          context,
          Routes.analyse,
          arguments: AnalyseScreen(apps: apps),
        );
      } catch (e, st) {
        const AppLogger('HomeScreen')
            .e('Failed to open Review & Remove screen', e, st);
      } finally {
        if (mounted) _openingReview = false;
      }
    }

    try {
      await go();
    } catch (e, st) {
      _openingReview = false;
      const AppLogger('HomeScreen').e('Failed in _openReview', e, st);
    }
  }

  SlideInUp buildSelectionBottomAppBar(
    BuildContext context,
    List<Application> selectedApps,
    AppLocalizations? translation,
    List<Application> displayedApps,
    Map<String, String> uadMap, {
    bool isUninstalledView = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return SlideInUp(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          // Capped so it doesn't stretch across a tablet; phones are narrower.
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Container(
                height: 64,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                // On phones (< ~420dp of bar) the full row doesn't fit, so the
                // count stays readable by tightening the icon buttons and dropping
                // the Review button's icon.
                child: LayoutBuilder(builder: (context, constraints) {
                  final compact = constraints.maxWidth < 420;
                  final density =
                      compact ? VisualDensity.compact : VisualDensity.standard;
                  return Row(
                    children: [
                      IconButton(
                        visualDensity: density,
                        icon: const Icon(Icons.close_rounded),
                        style: IconButton.styleFrom(
                          backgroundColor: colorScheme.surfaceContainerHighest,
                          foregroundColor: colorScheme.onSurfaceVariant,
                        ),
                        onPressed: () {
                          ref.read(widget.selectionProvider.notifier).state =
                              [];
                        },
                      ),
                      SizedBox(width: compact ? 8 : 12),
                      Expanded(
                        child: Text(
                          '${selectedApps.length} ${translation!.homeScreenSelected}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme.onSurface,
                                  ),
                        ),
                      ),
                      IconButton(
                        visualDensity: density,
                        tooltip: translation.selectAllShown,
                        icon: const Icon(Icons.select_all_rounded),
                        onPressed: () {
                          ref.read(widget.selectionProvider.notifier).state =
                              isUninstalledView
                                  ? List<Application>.from(displayedApps)
                                  : displayedApps
                                      .where((a) =>
                                          uadMap[a.packageName] !=
                                          'CantUninstall')
                                      .toList();
                        },
                      ),
                      FilledButton.tonalIcon(
                        key:
                            isUninstalledView ? null : TourKeys.reviewButtonKey,
                        style: FilledButton.styleFrom(
                          backgroundColor: isUninstalledView
                              ? colorScheme.primaryContainer
                              : colorScheme.errorContainer,
                          foregroundColor: isUninstalledView
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onErrorContainer,
                          shape: const StadiumBorder(),
                          padding: EdgeInsets.symmetric(
                              horizontal: compact ? 14 : 16),
                        ),
                        icon: compact
                            ? null
                            : Icon(isUninstalledView
                                ? Icons.restore_rounded
                                : Icons.delete_sweep_rounded),
                        label: Text(
                            isUninstalledView
                                ? translation.restoreSelected
                                : translation.homeScreenReviewAction,
                            maxLines: 1,
                            softWrap: false),
                        onPressed: isUninstalledView
                            ? () => _restoreSelected(selectedApps)
                            : () => _openReview(selectedApps),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A Material 3 Expressive app row: a tonal rounded icon container, bold
/// title, monospaced package name, a colored risk-dot chip, and (in
/// selection mode) a trailing check-circle indicator.
class _AppCard extends ConsumerWidget {
  const _AppCard({
    super.key,
    required this.app,
    required this.isSelected,
    required this.isSelectionMode,
    required this.removalType,
    required this.onTap,
    required this.onLongPress,
    required this.onDetails,
    this.onRestore,
    this.inGrid = false,
    this.isUninstalled = false,
  });

  final Application app;
  final bool isSelected;
  final bool isSelectionMode;
  final bool isUninstalled;
  final String? removalType;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onDetails;
  final VoidCallback? onRestore;

  /// A cell of the wide-screen grid rather than a full-width row.
  final bool inGrid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final hasChips = removalType != null || isUninstalled || !app.enabled;

    return CustomListTile(
      horizontalPadding: inGrid ? 4 : null,
      color: isSelected
          ? colorScheme.secondaryContainer
          : colorScheme.surfaceContainerLow,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: 44,
                  height: 44,
                  color: colorScheme.surfaceContainerHigh,
                  child: Consumer(builder: (context, ref, _) {
                    final iconAsync =
                        ref.watch(appIconProvider(app.packageName));
                    return iconAsync.when(
                      data: (iconBytes) {
                        if (iconBytes != null && iconBytes.isNotEmpty) {
                          return Image.memory(
                            iconBytes,
                            fit: BoxFit.contain,
                            gaplessPlayback: true,
                          );
                        }
                        return const Center(child: Icon(Icons.android));
                      },
                      loading: () => const Center(
                        child: AppLoader(size: 24),
                      ),
                      error: (err, stack) =>
                          const Center(child: Icon(Icons.android)),
                    );
                  }),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      app.appName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? colorScheme.onSecondaryContainer
                            : colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      app.packageName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                        color: isSelected
                            ? colorScheme.onSecondaryContainer
                                .withValues(alpha: 0.8)
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (hasChips) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          if (removalType != null)
                            RiskChip(removalType: removalType!),
                          if (isUninstalled)
                            const UninstalledChip()
                          else if (!app.enabled)
                            const DisabledChip(),
                        ],
                      ),
                    ] else if (inGrid) ...[
                      // Keeps the chip row's height so cards side by side
                      // line up whether or not they have a chip.
                      const SizedBox(height: 6),
                      const Visibility(
                        visible: false,
                        maintainSize: true,
                        maintainAnimation: true,
                        maintainState: true,
                        child: RiskChip(removalType: 'Unknown'),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: isSelectionMode
                    ? Container(
                        key: ValueKey(isSelected),
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? colorScheme.primary
                              : colorScheme.surfaceContainerHighest,
                        ),
                        child: isSelected
                            ? Icon(Icons.check,
                                size: 16, color: colorScheme.onPrimary)
                            : null,
                      )
                    : isUninstalled
                        ? TextButton.icon(
                            key: const ValueKey('restore'),
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                            ),
                            icon: const Icon(Icons.restore_rounded, size: 18),
                            label: Text(AppLocalizations.of(context)!.restore),
                            onPressed: onRestore,
                          )
                        : IconButton(
                            key: const ValueKey('details'),
                            tooltip:
                                AppLocalizations.of(context)!.appDetailsTooltip,
                            visualDensity: VisualDensity.compact,
                            icon: Icon(Icons.info_outline_rounded,
                                color: colorScheme.onSurfaceVariant),
                            onPressed: onDetails,
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String getFilterOptionLabel(String option, AppLocalizations translation) {
  if (option == 'All') return translation.all;
  return riskLabel(option, translation);
}
