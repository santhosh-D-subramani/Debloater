import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:systemappremover/Features/Home/Widget/initial_tutorial.dart';
import 'package:systemappremover/Features/Onboarding/onboarding.dart';

import '../Features/Home/Child Pages/Analyse/analyse_screen.dart';
import '../Features/Home/Child Pages/History/history_screen.dart';
import '../Features/Home/home_screen.dart';
import '../Features/Notification/notification_screen.dart';
import '../Features/Settings/Child Pages/About/about_screen.dart';
import '../Features/Settings/Child Pages/Display/display_screen.dart';
import '../Features/Settings/Child Pages/Language/language_screen.dart';
import '../Features/Settings/Child Pages/Logs/logs_screen.dart';
import '../Features/Settings/settings_screen.dart';
import '../Features/Splash/splash_screen.dart';

class Routes {
  static const splash = '/';
  static const home = '/home';
  static const initialTutorial = '/initialTutorial';
  static const history = '/history';
  static const onboarding = '/onboarding';
  static const onboardingPage2 = '/onboardingPage2';

  static const settings = '/settings';
  static const about = '/about';
  static const display = '/display';
  static const appIcon = '/appIcon';
  static const language = '/language';
  static const logs = '/logs';
  static const analyse = '/analyse';
  static const changelog = '/changelog';
  static const notification = '/notification';


  /// The routes the app starts with: only [initialRoute] itself. Flutter's
  /// default would also push `/` (Splash) underneath a nested name like
  /// `/onboarding`, and that hidden Splash then opened Home on top of it.
  static List<Route<dynamic>> initialRoutes(
          String initialRoute, BuildContext context) =>
      [allRoutes(RouteSettings(name: initialRoute), context)];

  static Route<dynamic> allRoutes(RouteSettings settings,BuildContext context) {
    bool isWideScreen = MediaQuery.of(context).size.width > 600;

    Route<dynamic> adaptiveRoute(Widget page) {
      if (isWideScreen) {
        // Wide screens (tablets / desktop windows): show the page as a
        // bottom sheet capped at 600px wide instead of a stretched full-screen
        // page. The pages are sheet-styled (handle + title) and size to content.
        return PageRouteBuilder(
          settings: settings,
          opaque: false,
          barrierDismissible: true,
          barrierColor: Colors.black54,
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 250),
          pageBuilder: (ctx, animation, secondaryAnimation) {
            final mq = MediaQuery.of(ctx);
            return Align(
              alignment: Alignment.bottomCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 600,
                  maxHeight: mq.size.height - mq.padding.top - 24,
                ),
                child: Material(
                  color: Theme.of(ctx).colorScheme.surface,
                  clipBehavior: Clip.antiAlias,
                  shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: page,
                ),
              ),
            );
          },
          transitionsBuilder: (_, animation, __, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(0.0, 1.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeOutCubic)),
              ),
              child: child,
            );
          },
        );
      } else {
        // ignore: deprecated_member_use
        return CupertinoSheetRoute(builder: (_) => page, settings: settings);
      }
    }
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(settings: settings, builder: (context) {
          return const SplashScreen();
        });
      case Routes.home:
        return MaterialPageRoute(settings: settings, builder: (context) {
          return const HomeScreen();
        });
        case Routes.initialTutorial:
        return MaterialPageRoute(settings: settings, builder: (context) {
          final args = settings.arguments;
          final enableClose = args is InitialTutorial ? args.enableClose : false;
          return InitialTutorial(enableClose: enableClose);
        });
      case Routes.history:
        return MaterialPageRoute(settings: settings, builder: (context) {
          return const HistoryScreen();
        });
      case Routes.settings:
        return MaterialPageRoute(settings: settings, builder: (context) {
          return const SettingsScreen();
        });
      case Routes.onboarding:
        return MaterialPageRoute(settings: settings, builder: (context) {
          return const Onboarding();
        });
      case Routes.onboardingPage2:
        return MaterialPageRoute(settings: settings, builder: (context) {
          return const OnboardingPage2();
        });
      case Routes.about:
        return adaptiveRoute(const AboutScreen());
      case Routes.display:
        return adaptiveRoute(const DisplayScreen());
      // case Routes.appIcon:
      //   return MaterialPageRoute(builder: (context) {
      //     return const AppIconScreen();
      //   });
      case Routes.language:
        return adaptiveRoute( const LanguageScreen());
      case Routes.logs:
        return MaterialPageRoute(settings: settings, builder: (context) {
          return const LogsScreen();
        });
      case Routes.notification:
        return adaptiveRoute(const NotificationScreen());
      case Routes.analyse:
        {
          final args = settings.arguments;
          final apps = args is AnalyseScreen ? args.apps : const <dynamic>[];
          return MaterialPageRoute(settings: settings, builder: (context) {
            return AnalyseScreen(apps: apps.cast());
          });
        }
    // case Routes.changelog:
    //   return MaterialPageRoute(builder: (context) => ChangelogPage());
    }
    return MaterialPageRoute(
        settings: settings,
        builder: (_) => const Scaffold(body: Text('Null returned')));
  }

}