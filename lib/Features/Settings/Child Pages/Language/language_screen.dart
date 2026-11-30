import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/l10n.dart';
import 'locale_provider.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final translation = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    // Watch the provider to get the current active locale for highlighting
    final currentLocale = ref.watch(localeProvider);

    return Material(
      color: colorScheme.surface, // Matches sheet background
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min, // shrink to fit content
          children: [
            // 1. Bottom Sheet Handle
            Padding(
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

            // 2. Title
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Row(
                children: [
                  Text(
                    translation!.languageTitle,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),

            // 3. Scrollable List
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: L10n.all.length,
                itemBuilder: (context, index) {
                  final locale = L10n.all[index];
                  final flag = _getFlag(locale.languageCode);
                  
                  // Check if this item is currently selected
                  final isSelected = currentLocale.languageCode == locale.languageCode;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: InkWell(
                      onTap: () {
                        ref.read(localeProvider.notifier).updateLocale(locale);
                        Navigator.pop(context);
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? colorScheme.primaryContainer
                              : colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                          leading: Text(
                            flag,
                            style: const TextStyle(fontSize: 28),
                          ),
                          title: Text(
                            _getLanguageName(locale),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                              color: isSelected 
                                  ? colorScheme.onPrimaryContainer 
                                  : colorScheme.onSurface,
                            ),
                          ),
                          trailing: isSelected
                              ? Icon(
                                  Icons.check_circle_rounded,
                                  color: colorScheme.primary,
                                )
                              : Icon(
                                  Icons.circle_outlined,
                                  color: colorScheme.outline,
                                ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getFlag(String languageCode) {
    switch (languageCode) {
      case 'en': return '🇺🇸';
      case 'de': return '🇩🇪';
      case 'fr': return '🇫🇷';
      case 'hi': return '🇮🇳';
      case 'ta': return '🇮🇳';
      case 'zh': return '🇨🇳';
      case 'ja': return '🇯🇵';
      case 'es': return '🇪🇸';
      case 'pt': return '🇵🇹';
      case 'ru': return '🇷🇺';
      default: return '🌐';
    }
  }

  String _getLanguageName(Locale locale) {
    switch (locale.languageCode) {
      case 'en': return 'English';
      case 'de': return 'Deutsch';
      case 'fr': return 'Français';
      case 'hi': return 'हिन्दी';
      case 'ta': return 'தமிழ்';
      case 'zh': return '中文';
      case 'ja': return '日本語';
      case 'es': return 'Español';
      case 'pt': return 'Português';
      case 'ru': return 'Русский';
      default: return 'Unknown';
    }
  }
}