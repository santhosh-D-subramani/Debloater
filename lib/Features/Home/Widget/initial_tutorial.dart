import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/Widgets/risk_chip.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

/// Four-step "how it works" walkthrough. Each step pairs a short text with a
/// small illustration built from the app's own widgets (risk chips, method
/// cards, ...) so it always matches the real UI and follows the theme.
class InitialTutorial extends ConsumerStatefulWidget {
  const InitialTutorial({
    super.key,
    required this.enableClose,
  });
  final bool enableClose;
  @override
  ConsumerState createState() => _InitialTutorialState();
}

class _InitialTutorialState extends ConsumerState<InitialTutorial> {
  static const _stepCount = 4;
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _stepCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Home is right underneath; pushing a new one would stack a second Home.
      Navigator.pop(context);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final titles = [
      translation.tutorialStepTitle1,
      translation.tutorialStepTitle2,
      translation.tutorialStepTitle3,
      translation.tutorialStepTitle4,
    ];
    final texts = [
      translation.tutorialStep1,
      translation.tutorialStep2,
      '', // the three method cards already say it all
      translation.tutorialStep4,
    ];
    final illustrations = <Widget>[
      const _SelectDemo(),
      const _RiskDemo(),
      const _MethodsDemo(),
      const _UndoDemo(),
    ];

    return Scaffold(
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          onPageChanged: (index) => setState(() => _currentPage = index),
          itemCount: _stepCount,
          itemBuilder: (context, index) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: illustrations[index],
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child:
                            _PageDots(count: _stepCount, current: _currentPage),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        titles[index],
                        style: theme.textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      if (texts[index].isNotEmpty)
                        Text(texts[index], style: theme.textTheme.titleMedium),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              if (_currentPage > 0)
                IconButton.filledTonal(
                  onPressed: _previousPage,
                  icon: const Icon(Icons.chevron_left_rounded, size: 30),
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                    onPressed: _nextPage,
                    child: Text(
                      _currentPage == _stepCount - 1
                          ? translation.finish
                          : translation.next,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              if (widget.enableClose)
                IconButton.filledTonal(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 30),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Animated pill page indicator: the current page stretches into a pill.
class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == current ? 28 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == current
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Step illustrations
// ---------------------------------------------------------------------------

/// A skeleton app row (icon block + two text bars + risk chip), the way a Home
/// row looks, without any real app name so it works in every language.
class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow({required this.risk, this.selected = false});

  final String risk;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget bar(double width, double height) => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: scheme.onSurface.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(6),
          ),
        );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color:
            selected ? scheme.secondaryContainer : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(Icons.android_rounded,
                color: scheme.onSurfaceVariant, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                bar(110, 12),
                const SizedBox(height: 6),
                bar(170, 9),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: RiskChip(removalType: risk),
                ),
              ],
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Container(
              key: ValueKey(selected),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    selected ? scheme.primary : scheme.surfaceContainerHighest,
              ),
              child: selected
                  ? Icon(Icons.check, size: 16, color: scheme.onPrimary)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// Step 1: a row gets selected, then the Review & Remove button appears.
class _SelectDemo extends StatefulWidget {
  const _SelectDemo();

  @override
  State<_SelectDemo> createState() => _SelectDemoState();
}

class _SelectDemoState extends State<_SelectDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        final selected = t > 0.25 && t < 0.9;
        final showButton = t > 0.45 && t < 0.9;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _SkeletonRow(risk: 'Recommended'),
            const SizedBox(height: 8),
            _SkeletonRow(risk: 'Advanced', selected: selected),
            const SizedBox(height: 8),
            const _SkeletonRow(risk: 'Expert'),
            const SizedBox(height: 14),
            SizedBox(
              height: 48,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: showButton ? 1 : 0,
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.errorContainer,
                    foregroundColor: scheme.onErrorContainer,
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.delete_sweep_rounded),
                  label: Text(translation.homeScreenReviewAction),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Step 2: the five risk tags the app uses.
class _RiskDemo extends StatelessWidget {
  const _RiskDemo();

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 12,
      children: [
        RiskChip(removalType: 'Recommended'),
        RiskChip(removalType: 'Advanced'),
        RiskChip(removalType: 'Expert'),
        RiskChip(removalType: 'Unsafe'),
        RiskChip(removalType: 'CantUninstall'),
      ],
    );
  }
}

/// Step 3: the three removal methods, with the app's own descriptions.
class _MethodsDemo extends StatelessWidget {
  const _MethodsDemo();

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _MethodCard(
          icon: Icons.delete_outline_rounded,
          title: translation.uninstall,
          description: translation.methodUninstallDesc,
        ),
        const SizedBox(height: 8),
        _MethodCard(
          icon: Icons.save_outlined,
          title: translation.keepDataUninstall,
          description: translation.methodKeepDataDesc,
        ),
        const SizedBox(height: 8),
        _MethodCard(
          icon: Icons.pause_circle_outline_rounded,
          title: translation.disable,
          description: translation.methodDisableDesc,
        ),
      ],
    );
  }
}

class _MethodCard extends StatelessWidget {
  const _MethodCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(description,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Step 4: the result card with Undo, and the Restore tab it can be undone from.
class _UndoDemo extends StatelessWidget {
  const _UndoDemo();

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Icon(Icons.check_circle_rounded, color: scheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  translation.removeResultSuccess(1),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
              FilledButton.tonal(
                onPressed: () {},
                child: Text(translation.undoButton),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, color: scheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Text(translation.restore, style: theme.textTheme.titleMedium),
          ],
        ),
      ],
    );
  }
}
