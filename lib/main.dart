import 'dart:io';

import 'package:flutter/material.dart';
import 'dart:ui'; // Enable custom PointerDeviceKind support
import 'package:flutter_app_info/flutter_app_info.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:systemappremover/Common/remote_config.dart';
import 'package:systemappremover/Common/Utils/logger.dart';
import 'package:systemappremover/Common/Utils/web_view_checker.dart';
import 'package:systemappremover/Common/firebase.dart';
import 'package:systemappremover/Common/shared_prefs_helper.dart';
import 'package:systemappremover/l10n/l10n.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

import '/Common/common.dart';
import 'Common/Providers/theme_provider.dart';
import 'Common/navigation_service.dart';
import 'Common/routes.dart';
import 'Features/Settings/Child Pages/Language/locale_provider.dart';

final AppRouteObserver routeObserver = AppRouteObserver();

const _log = AppLogger('Startup');

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Handle widget build errors gracefully to avoid red/grey crash screens
  ErrorWidget.builder = (FlutterErrorDetails details) {
    FirebaseHelper.recordError(
      details.exception,
      details.stack,
      reason: 'Widget Build Error: ${details.context?.toDescription()}',
      fatal: false,
    );
    return Material(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.warning_amber_rounded, size: 48, color: Colors.orange),
              SizedBox(height: 12),
              Text(
                'Something went wrong displaying this view.',
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  };

  // Fast, local-only setup that the first frame depends on. Each step has its
  // own try/catch so one failing service never blocks startup.
  try {
    await SharedPrefsHelper.init();
  } catch (e, stack) {
    _log.e('SharedPrefs init failed', e, stack);
  }
  try {
    await FirebaseHelper.initFirebase();
  } catch (e, stack) {
    _log.e('Firebase init failed', e, stack);
  }
  try {
    await FirebaseHelper.initCrashAnalytics();
  } catch (e, stack) {
    _log.e('Crashlytics init failed', e, stack);
  }
  if (Platform.isAndroid) {
    try {
      await WebViewChecker.reinstallExceptionHandler();
      await WebViewChecker.isWebViewAvailable();
    } catch (e, stack) {
      _log.e('WebViewChecker setup failed', e, stack);
    }
    try {
      // Sets defaults and starts the network fetch in the background, so this
      // returns immediately and `Config` getters are safe to read from here on.
      await Config.initConfig();
    } catch (e, stack) {
      _log.e('Remote Config init failed', e, stack);
    }
  }

  _log.i('App started');

  AppInfoData? appInfoData;
  try {
    appInfoData = await AppInfoData.get();
  } catch (e, stack) {
    _log.e('AppInfoData.get failed', e, stack);
  }

  runApp(
    ProviderScope(
      child: appInfoData != null
          ? AppInfo(
              data: appInfoData,
              child: const SystemAppRemover(),
            )
          : const SystemAppRemover(),
    ),
  );
}

class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

class SystemAppRemover extends ConsumerStatefulWidget {
  const SystemAppRemover({super.key});

  @override
  ConsumerState createState() => _SystemAppRemoverState();
}

class _SystemAppRemoverState extends ConsumerState<SystemAppRemover> {
  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final themeState = ref.watch(themeNotifierProvider);
    // ref.watch(iconStateProvider);
    return MaterialApp(
      scrollBehavior: AppScrollBehavior(),
      navigatorKey: navigatorKey,
      navigatorObservers: [routeObserver],
      title: appTitle,
      debugShowCheckedModeBanner: false,
      themeMode: themeState.themeMode,
      supportedLocales: L10n.all,
      locale: locale,
      theme: getTheme(
        themeState.colorMode,
        Brightness.light,
        themeState.dynamicColors,
        themeState.seedColor,
        themeState.pureDarkMode,
      ),
      darkTheme: getTheme(
        themeState.colorMode,
        Brightness.dark,
        themeState.dynamicColors,
        themeState.seedColor,
        themeState.pureDarkMode,
      ),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: Routes.onboarding,
      onGenerateInitialRoutes: (String initialRoute) =>
          Routes.initialRoutes(initialRoute, context),
      onGenerateRoute: (RouteSettings settings) =>
          Routes.allRoutes(settings, context),
    );
  }
}

extension PaddingExtention on Widget {
  Widget withPadding({
    double? right,
    double? left,
    double? top,
    double? bottom,
    double? padding,
    double? vertical,
    double? horizontal,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        top: top ?? vertical ?? padding ?? 0,
        bottom: bottom ?? vertical ?? padding ?? 0,
        left: left ?? horizontal ?? padding ?? 0,
        right: right ?? horizontal ?? padding ?? 0,
      ),
      child: this,
    );
  }
}
