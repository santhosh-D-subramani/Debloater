import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../Common/Providers/theme_provider.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

// Kept this as requested, though ideally this state belongs inside themeNotifier
final pureDarkModeProvider = StateProvider((ref) => false);

class DisplayScreen extends ConsumerWidget {
  const DisplayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    // Watch Theme State
    final themeState = ref.watch(themeNotifierProvider);
    final isLightMode = theme.brightness == Brightness.light;
    final pureDarkMode = themeState.pureDarkMode;

    return Material(
      color: colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Drag Handle
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),

            // 2. Title
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Text(
                translation.displayTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
            ),

            // 3. Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section Header
                    Padding(
                      padding: const EdgeInsets.only(left: 8, bottom: 12),
                      child: Text(
                        translation.displayAppearance,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Theme Mode Selector (Segmented Button)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _buildThemeSelector(context, ref, themeState.themeMode, translation),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Pure Dark Mode Toggle (Visible only in Dark Mode)
                    if (!isLightMode) ...[
                      Container(
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: SwitchListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                          title: Text(
                            translation.displayPureDarkMode,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          secondary: Icon(
                            Icons.contrast, 
                            color: colorScheme.primary,
                          ),
                          value: pureDarkMode,
                          activeThumbColor: colorScheme.primary,
                          onChanged: (value) {
                            ref.read(pureDarkModeProvider.notifier).state = value;
                            ref
                                .read(themeNotifierProvider.notifier)
                                .updatePureDarkMode(value);
                          },
                        ),
                      ),
                      const SizedBox(height: 24), // Bottom padding
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSelector(BuildContext context, WidgetRef ref, ThemeMode currentMode, AppLocalizations translation) {
    return SegmentedButton<ThemeMode>(
      showSelectedIcon: false,
      style: const ButtonStyle(visualDensity: VisualDensity.comfortable),
      segments: <ButtonSegment<ThemeMode>>[
        ButtonSegment<ThemeMode>(
          value: ThemeMode.system,
          label: Text(translation.displaySystemMode),
          icon: const Icon(Icons.settings_brightness_rounded),
        ),
        ButtonSegment<ThemeMode>(
          value: ThemeMode.light,
          label: Text(translation.displayLightMode),
          icon: const Icon(Icons.light_mode_rounded),
        ),
        ButtonSegment<ThemeMode>(
          value: ThemeMode.dark,
          label: Text(translation.displayDarkMode),
          icon: const Icon(Icons.dark_mode_rounded),
        ),
      ],
      selected: <ThemeMode>{currentMode},
      onSelectionChanged: (Set<ThemeMode> newSelection) {
        ref
            .read(themeNotifierProvider.notifier)
            .updateThemeMode(newSelection.first);
      },
    );
  }
}