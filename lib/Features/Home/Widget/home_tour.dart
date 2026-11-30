import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:once/once.dart';
import 'package:systemappremover/Common/Utils/mediaquery_extentions.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

/// Set to true (Settings > Interactive Tutorial) to make Home replay its tour;
/// Home resets it once handled.
final homeTourRequestProvider = StateProvider<bool>((ref) => false);

/// Keys for the real Home widgets the guided tours point at. They are assigned
/// in `home_screen.dart`; a target whose widget isn't on screen is skipped.
class TourKeys {
  TourKeys._();

  static final searchKey = GlobalKey();
  static final firstAppKey = GlobalKey();
  static final restoreNavKey = GlobalKey();
  static final reviewButtonKey = GlobalKey();
}

/// Persisted "already shown" flags (via `once`), so each tour runs once per
/// install unless the user replays it from Settings.
class TourFlags {
  TourFlags._();

  static const home = 'HomeTourV1';
  static const selection = 'SelectionTourV1';

  /// Makes both tours eligible again (Settings > Interactive Tutorial).
  static void reset() {
    Once.clear(key: home);
    Once.clear(key: selection);
  }
}

class _Step {
  const _Step(this.key, this.title, this.body, this.align, {this.rounded = true});

  final GlobalKey key;
  final String title;
  final String body;
  final ContentAlign align;
  final bool rounded;
}

TargetFocus _target(int index, int count, _Step step, AppLocalizations t) {
  final isFirst = index == 0;
  final isLast = index == count - 1;
  return TargetFocus(
    identify: 'tour-$index',
    keyTarget: step.key,
    shape: step.rounded ? ShapeLightFocus.RRect : ShapeLightFocus.Circle,
    radius: 16,
    alignSkip: Alignment.topRight,
    contents: [
      TargetContent(
        align: step.align,
        builder: (context, controller) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              step.title,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 10),
            Text(step.body, style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (!isFirst)
                  TextButton(
                    onPressed: controller.previous,
                    child: Text(t.coachPreviousBtn,
                        style: const TextStyle(color: Colors.white70)),
                  ),
                TextButton(
                  onPressed: controller.next,
                  child: Text(
                    isLast
                        ? (count == 1 ? t.coachGotItBtn : t.coachFinishBtn)
                        : t.coachNextBtn,
                    style: TextStyle(
                      color: isLast ? Colors.amber : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}

void _show(BuildContext context, List<_Step> steps) {
  final t = AppLocalizations.of(context)!;
  // Skip targets that aren't laid out right now (e.g. the app list is empty).
  final visible =
      steps.where((s) => s.key.currentContext != null).toList(growable: false);
  if (visible.isEmpty) return;
  TutorialCoachMark(
    targets: [
      for (var i = 0; i < visible.length; i++)
        _target(i, visible.length, visible[i], t),
    ],
    colorShadow: Colors.black,
    textSkip: t.skipBtn.toUpperCase(),
    paddingFocus: 8,
    opacityShadow: 0.85,
  ).show(context: context);
}

/// Home tour: search, selecting an app, and the Restore tab.
void showHomeTour(BuildContext context) {
  final t = AppLocalizations.of(context)!;
  // Restore is in the bottom bar on phones and the side rail on wider screens.
  final restoreAlign = context.windowSize == WindowSize.compact
      ? ContentAlign.top
      : ContentAlign.right;
  _show(context, [
    _Step(TourKeys.searchKey, t.coachSearchAppsTitle, t.coachSearchAppsBody,
        ContentAlign.bottom,
        rounded: false),
    _Step(TourKeys.firstAppKey, t.tutorialStepTitle1, t.tourSelectBody,
        ContentAlign.bottom),
    _Step(TourKeys.restoreNavKey, t.coachRestoreTitle, t.coachRestoreBody,
        restoreAlign),
  ]);
}

/// Shown the first time apps are selected: points at Review & Remove.
void showSelectionTour(BuildContext context) {
  final t = AppLocalizations.of(context)!;
  _show(context, [
    _Step(TourKeys.reviewButtonKey, t.homeScreenReviewAction, t.tourReviewBody,
        ContentAlign.top),
  ]);
}
