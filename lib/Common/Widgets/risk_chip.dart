import 'package:flutter/material.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

/// Dot color for a UAD removal category (`Recommended`, `Advanced`, ...).
Color riskColor(String removal, ColorScheme colorScheme) {
  switch (removal) {
    case 'Recommended':
      return Colors.green;
    case 'Advanced':
      return Colors.orange;
    case 'Expert':
      return Colors.blue;
    case 'Unsafe':
      return Colors.red;
    case 'CantUninstall':
    default:
      return colorScheme.outline;
  }
}

/// Localized name of a UAD removal category. The category itself stays the
/// English key from the list; only what the user reads is translated.
String riskLabel(String removal, AppLocalizations translation) {
  switch (removal) {
    case 'Recommended':
      return translation.homeScreenRecommendedTitle;
    case 'Advanced':
      return translation.homeScreenAdvancedTitle;
    case 'Expert':
      return translation.homeScreenExpertTitle;
    case 'Unsafe':
      return translation.homeScreenUnsafeTitle;
    case 'CantUninstall':
      return translation.homeScreenWontUninstallTitle;
    case 'Unknown':
      return translation.homeScreenUnknownTitle;
    case 'Disabled':
      return translation.removedDisabledLabel;
    case 'Uninstalled':
      return translation.uninstalledLabel;
    default:
      return removal;
  }
}

/// A small pill with a colored dot and the localized risk name, optionally
/// followed by a count (e.g. "Recommended 3").
class RiskChip extends StatelessWidget {
  const RiskChip({super.key, required this.removalType, this.count});

  final String removalType;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final translation = AppLocalizations.of(context)!;
    final dot = riskColor(removalType, colorScheme);
    final label = riskLabel(removalType, translation);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: dot.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            count == null ? label : '$label $count',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: dot,
                  fontWeight: FontWeight.w600,
                  fontSize: 10.5,
                ),
          ),
        ],
      ),
    );
  }
}

/// Marks an app that is installed but disabled (`pm disable-user`).
class DisabledChip extends StatelessWidget {
  const DisabledChip({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final translation = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.pause_circle_rounded,
              size: 11, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            translation.removedDisabledLabel,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                  fontSize: 10.5,
                ),
          ),
        ],
      ),
    );
  }
}

/// Marks an app that was uninstalled for user 0 and remembered in history.
class UninstalledChip extends StatelessWidget {
  const UninstalledChip({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final translation = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete_outline_rounded,
              size: 11, color: colorScheme.error),
          const SizedBox(width: 4),
          Text(
            translation.uninstalledLabel,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colorScheme.error,
                  fontWeight: FontWeight.w600,
                  fontSize: 10.5,
                ),
          ),
        ],
      ),
    );
  }
}
