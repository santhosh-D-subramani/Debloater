import 'dart:async';
import 'package:device_apps_ng/device_apps_ng.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/Widgets/risk_chip.dart';
import 'package:systemappremover/Common/shared_prefs_helper.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

Future<bool?> showNonRecommendedWarningDialog(
  BuildContext context, {
  required List<Application> nonRecommendedApps,
  required List<Application> allSelectedApps,
  required Map<String, String> uadMap,
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: NonRecommendedWarningDialog(
          nonRecommendedApps: nonRecommendedApps,
          allSelectedApps: allSelectedApps,
          uadMap: uadMap,
        ),
      ),
    ),
  );
}

class NonRecommendedWarningDialog extends ConsumerStatefulWidget {
  const NonRecommendedWarningDialog({
    super.key,
    required this.nonRecommendedApps,
    required this.allSelectedApps,
    required this.uadMap,
  });

  final List<Application> nonRecommendedApps;
  final List<Application> allSelectedApps;
  final Map<String, String> uadMap;

  @override
  ConsumerState<NonRecommendedWarningDialog> createState() =>
      _NonRecommendedWarningDialogState();
}

class _NonRecommendedWarningDialogState
    extends ConsumerState<NonRecommendedWarningDialog> {
  int _remainingSeconds = 5;
  Timer? _countdownTimer;
  bool _dontShowAgain = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_remainingSeconds > 1) {
          _remainingSeconds--;
        } else {
          _remainingSeconds = 0;
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _handleProceed() async {
    if (_dontShowAgain) {
      ref
          .read(SharedPrefsHelper
              .isNonRecommendedWarningDismissedPrefProvider
              .notifier)
          .update(true);
      await SharedPrefsHelper.setNonRecommendedWarningDismissed(true);
    }
    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isMixed =
        widget.nonRecommendedApps.length < widget.allSelectedApps.length;
    final isLocked = _remainingSeconds > 0;
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final isCompactHeight = screenHeight < 600;
    final listMaxHeight = isCompactHeight ? 95.0 : 160.0;

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      backgroundColor: colorScheme.surfaceContainerHigh,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      actionsOverflowDirection: VerticalDirection.down,
      actionsOverflowButtonSpacing: 8,
      actionsAlignment: MainAxisAlignment.end,
      title: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: colorScheme.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              color: colorScheme.onErrorContainer,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              translation.nonRecommendedWarningTitle,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isMixed
                    ? translation.nonRecommendedWarningMixedMessage(
                        widget.nonRecommendedApps.length)
                    : translation.nonRecommendedWarningOnlyMessage(
                        widget.nonRecommendedApps.length),
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 10),

              // List of non-recommended apps
              Container(
                constraints: BoxConstraints(maxHeight: listMaxHeight),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (int i = 0;
                            i < widget.nonRecommendedApps.length;
                            i++) ...[
                          if (i > 0)
                            Divider(
                              height: 8,
                              color: colorScheme.outlineVariant
                                  .withValues(alpha: 0.3),
                            ),
                          _AppRow(
                            app: widget.nonRecommendedApps[i],
                            removal: widget.uadMap[
                                    widget.nonRecommendedApps[i].packageName] ??
                                'Unknown',
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Caution notice
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.error.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: 18,
                      color: colorScheme.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        translation.nonRecommendedWarningRiskBody,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onErrorContainer,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Don't show again checkbox
              InkWell(
                onTap: () {
                  setState(() {
                    _dontShowAgain = !_dontShowAgain;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _dontShowAgain,
                        onChanged: (val) {
                          setState(() {
                            _dontShowAgain = val ?? false;
                          });
                        },
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation.nonRecommendedDontShowAgainTitle,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            Text(
                              translation.nonRecommendedDontShowAgainSubtitle,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontSize: 11,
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
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(false),
          style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            translation.nonRecommendedWarningCancel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        FilledButton.icon(
          onPressed: isLocked ? null : _handleProceed,
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.error,
            foregroundColor: colorScheme.onError,
            disabledBackgroundColor:
                colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
            disabledForegroundColor: colorScheme.onSurfaceVariant,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: isLocked
              ? const Icon(Icons.timer_outlined, size: 16)
              : const Icon(Icons.check_rounded, size: 16),
          label: Text(
            isLocked
                ? '${translation.nonRecommendedWarningProceed} (${_remainingSeconds}s)'
                : translation.nonRecommendedWarningProceed,
            style: const TextStyle(fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _AppRow extends StatelessWidget {
  const _AppRow({
    required this.app,
    required this.removal,
  });

  final Application app;
  final String removal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  app.appName,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  app.packageName,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          RiskChip(removalType: removal),
        ],
      ),
    );
  }
}
