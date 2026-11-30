import 'package:device_apps_ng/device_apps_ng.dart';

import '../home_provider.dart';

/// Pseudo-category for the Home filter pills: apps disabled with
/// `pm disable-user` (read live from each app's `enabled` flag).
const String disabledFilter = 'Disabled';

/// Pseudo-category for the Home filter pills: apps uninstalled for user 0
/// and remembered in history.
const String uninstalledFilter = 'Uninstalled';

/// Applies the Home list's search, risk pills, source filter and sort to
/// [apps], returning a new list (the provider's own list is never reordered).
///
/// - [riskFilters] holds pill names: 'All', UAD categories, 'Unknown' (apps
///   missing from the UAD list), [disabledFilter], or [uninstalledFilter].
/// - [sourceFilter] is 'All' or a UAD source list ("Oem", "Google", ...).
List<Application> filterAndSortApps({
  required List<Application> apps,
  required Map<String, String> removalMap,
  required Map<String, String> sourceMap,
  required Set<String> riskFilters,
  required String sourceFilter,
  required HomeSort sort,
  String query = '',
}) {
  final q = query.trim().toLowerCase();
  final all = riskFilters.contains('All');
  final onlyDisabled = riskFilters.contains(disabledFilter);
  final onlyUninstalled = riskFilters.contains(uninstalledFilter);

  bool matchesRisk(Application app) {
    if (onlyUninstalled) return true;
    if (onlyDisabled) return !app.enabled;
    if (all) return true;
    final type = removalMap[app.packageName];
    if (type == null || type.isEmpty) return riskFilters.contains('Unknown');
    return riskFilters.contains(type);
  }

  bool matchesQuery(Application app) =>
      q.isEmpty ||
      app.appName.toLowerCase().contains(q) ||
      app.packageName.toLowerCase().contains(q);

  final result = apps
      .where((app) =>
          matchesQuery(app) &&
          matchesRisk(app) &&
          (sourceFilter == 'All' || sourceMap[app.packageName] == sourceFilter))
      .toList();

  result.sort((a, b) {
    if (sort == HomeSort.risk) {
      final byRisk = riskRank(removalMap[a.packageName])
          .compareTo(riskRank(removalMap[b.packageName]));
      if (byRisk != 0) return byRisk;
    }
    return a.appName.toLowerCase().compareTo(b.appName.toLowerCase());
  });
  return result;
}
