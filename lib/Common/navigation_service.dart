import 'package:flutter/material.dart';

/// App-wide navigator key.
///
/// Lets code without a local [BuildContext] (e.g. static helpers called from
/// Riverpod notifiers) show UI such as the Shizuku-required bottom sheet.
/// Prefer passing a [BuildContext] explicitly when one is available; this is
/// the fallback for call sites that don't have one.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// The current [BuildContext] of the root navigator, if it's mounted.
BuildContext? get rootNavigatorContext => navigatorKey.currentContext;

/// Tracks the active route for diagnostic/Crashlytics reporting without exposing PII.
String currentRouteName = '/';

/// Route observer that tracks the current route name for crash reporting.
class AppRouteObserver extends RouteObserver<ModalRoute<void>> {
  void _update(Route<dynamic>? route) {
    if (route != null && route.settings.name != null) {
      currentRouteName = route.settings.name!;
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _update(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _update(newRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _update(previousRoute);
  }
}

