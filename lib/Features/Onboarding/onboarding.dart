import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/Utils/mediaquery_extentions.dart';
import 'package:systemappremover/Common/Utils/theme_extentions.dart';
import 'package:systemappremover/Common/Widgets/app_logo.dart';
import 'package:systemappremover/Common/Widgets/blur_fade.dart';
import 'package:systemappremover/Common/Widgets/custom_list_tile.dart';
import 'package:systemappremover/Common/routes.dart';
import 'package:systemappremover/Common/shared_prefs_helper.dart';
import 'package:systemappremover/main.dart';

import '../../l10n/app_localizations.dart';

class Onboarding extends ConsumerStatefulWidget {
  const Onboarding({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OnboardingState();
}

class _OnboardingState extends ConsumerState<Onboarding> with RouteAware {
  bool _isVisible = false;
  bool _isNavigating = false;

  @override
  void initState() {
    debugPrint('NAVDBG Onboarding init ${identityHashCode(this)}'); // NAVDBG
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final result =
          ref.read(SharedPrefsHelper.isOnBoardingCompletedPrefProvider);
      if (result) {
        Navigator.pushReplacementNamed(context, Routes.splash);
      }
      if (kDebugMode) {
        print('isOnBoardingCompletedPrefProvider: $result');
      }
    });
    Future.delayed(Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => _isVisible = !_isVisible);
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    debugPrint('NAVDBG Onboarding dispose ${identityHashCode(this)}'); // NAVDBG
    super.dispose();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    if (!mounted) return;
    setState(() => _isVisible = !_isVisible);
  }

  @override
  Widget build(BuildContext context) {
    var translation = AppLocalizations.of(context)!;
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: FilledButton(
          onPressed: _isNavigating
              ? null
              : () async {
                  if (_isNavigating) return;
                  _isNavigating = true;
                  setState(() => _isVisible = !_isVisible);
                  await Future.delayed(const Duration(seconds: 1));
                  if (!context.mounted) return;
                  Navigator.pushNamed(context, Routes.onboardingPage2);
                },
          style: FilledButton.styleFrom(
            minimumSize: Size(
                MediaQuery.of(context).size.width < 800
                    ? MediaQuery.of(context).size.width
                    : MediaQuery.of(context).size.width / 2,
                56),
          ),
          child: Text(
            translation.getStartedButton,
            style: context.textTheme.titleLarge
                ?.copyWith(color: Theme.of(context).colorScheme.onPrimary, fontWeight: FontWeight.w700),
          ),
        ).withPadding(horizontal: 8 * 2, bottom: 8),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: CustomListTile(
              color: Colors.transparent,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Spacer(),
                  AppLogo(withText: false, withVersion: false),
                  Text(
                    translation.appTitle,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  normalText(translation.uninstallBloatwareMessage, context),
                  // Spacer(),
                  BlurFade(
                    delay: const Duration(milliseconds: 100),
                    isVisible: _isVisible,
                    child: _FeatureCard(
                      icon: Icons.remove_circle_outline_rounded,
                      title: translation.removeBloatwaresTitle,
                      subtitle: translation.removeBloatwaresSubtitle,
                    ),
                  ),
                  BlurFade(
                    delay: const Duration(milliseconds: 300),
                    isVisible: _isVisible,
                    child: _FeatureCard(
                      icon: Icons.desktop_windows_rounded,
                      title: translation.noComputerNeededTitle,
                      subtitle: translation.noComputerNeededSubtitle,
                    ),
                  ),
                  BlurFade(
                    delay: const Duration(milliseconds: 500),
                    isVisible: _isVisible,
                    child: _FeatureCard(
                      icon: Icons.lock_open_rounded,
                      title: translation.noRootRequiredTitle,
                      subtitle: translation.noRootRequiredSubtitle,
                    ),
                  ),
                  BlurFade(
                    delay: const Duration(milliseconds: 700),
                    isVisible: _isVisible,
                    child: _FeatureCard(
                      icon: Icons.handshake_rounded,
                      title: translation.trustedHelperAppTitle,
                      subtitle: translation.trustedHelperAppSubtitle,
                    ),
                  ),
                  // Spacer(),
                  // Spacer(),

                  // Spacer(),
                ],
              ).withPadding(padding: 8 * 2),
            ),
          ),
        ),
      ),
    );
  }
}

Text largeText(String text, context) {
  return Text(
    text,
    textAlign: TextAlign.center,
    style: Theme.of(context)
        .textTheme
        .displayLarge
        ?.copyWith(fontWeight: FontWeight.bold),
  );
}

Text normalText(String text, context) {
  return Text(
    text,
    textAlign: TextAlign.center,
    style: Theme.of(context)
        .textTheme
        .bodyLarge
        ?.copyWith(fontWeight: FontWeight.bold),
  );
}

class OnboardingPage2 extends ConsumerStatefulWidget {
  const OnboardingPage2({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OnboardingPageState2();
}

class _OnboardingPageState2 extends ConsumerState<OnboardingPage2>
    with RouteAware {
  bool _isVisible = false;
  bool _isNavigating = false;

  @override
  void initState() {
    Future.delayed(Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _isVisible = !_isVisible);
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    if (!mounted) return;
    setState(() => _isVisible = !_isVisible);
  }

  @override
  Widget build(BuildContext context) {
    var translation = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        forceMaterialTransparency: true,
      ),
      extendBodyBehindAppBar: true,
      bottomNavigationBar: SafeArea(
        child: BlurFade(
          delay: const Duration(milliseconds: 800),
          isVisible: _isVisible,
          child: FilledButton(
            onPressed: _isNavigating
                ? null
                : () async {
                    if (_isNavigating) return;
                    _isNavigating = true;
                    setState(() => _isVisible = !_isVisible);
                    final onBoardingNotifier = ref.read(SharedPrefsHelper
                        .isOnBoardingCompletedPrefProvider.notifier);
                    await Future.delayed(const Duration(milliseconds: 1300));
                    await onBoardingNotifier.update(true);
                    if (!context.mounted) return;
                    Navigator.pushReplacementNamed(context, Routes.splash);
                  },
            style: FilledButton.styleFrom(
              minimumSize: Size(
                  MediaQuery.of(context).size.width < 800
                      ? MediaQuery.of(context).size.width
                      : MediaQuery.of(context).size.width / 2,
                  56),
            ),
            child: Text(
              translation.understoodLetsGoButton,
              style: context.textTheme.titleLarge
                ?.copyWith(color: Theme.of(context).colorScheme.onPrimary, fontWeight: FontWeight.w700),
            ),
          ),
        ).withPadding(horizontal: 8 * 2, bottom: 8),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: CustomListTile(
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              //   crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: kToolbarHeight,
                ),
                //  // Spacer(),
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.asset(
                    'assets/shizuku.png',
                    width: 100,
                    height: 100,
                  ),
                ),
                Center(
                  child: Text(
                    translation.whyShizukuWorksTitle,
                    style: context.textTheme.displaySmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  height: context.screenWidth * 0.10,
                ),
                BlurFade(
                  delay: const Duration(milliseconds: 200),
                  isVisible: _isVisible,
                  child: _FeatureCard(
                    icon: Icons.build_circle_rounded,
                    title: translation.safeWorkaroundTitle,
                    subtitle: translation.safeWorkaroundSubtitle,
                  ),
                ),
                BlurFade(
                  delay: const Duration(milliseconds: 400),
                  isVisible: _isVisible,
                  child: _FeatureCard(
                    icon: Icons.security_rounded,
                    title: translation.fullControlTitle,
                    subtitle: translation.fullControlSubtitle,
                  ),
                ),
                BlurFade(
                  delay: const Duration(milliseconds: 600),
                  isVisible: _isVisible,
                  child: _FeatureCard(
                    icon: Icons.info_rounded,
                    title: translation.openSourceTitle,
                    subtitle: translation.openSourceSubtitle,
                  ),
                ),
                // Spacer(),

                // Spacer(),
                // Spacer(),
              ],
            ).withPadding(padding: 8 * 2),
          ),
        ),
      ),
    );
  }
}

/// A tonal rounded feature row: icon tile + title/subtitle.
class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, size: 28, color: colorScheme.onSecondaryContainer),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: textTheme.bodyMedium
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
