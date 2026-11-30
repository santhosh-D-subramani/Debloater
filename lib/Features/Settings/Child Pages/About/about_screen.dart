import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:once/once.dart';
import 'package:systemappremover/Common/Widgets/app_logo.dart';
import 'package:systemappremover/Common/firebase.dart';
import 'package:systemappremover/Common/utils.dart';
import 'package:systemappremover/l10n/app_localizations.dart';
import 'package:systemappremover/Common/common.dart';
import '../../../../Common/remote_config.dart';
import 'Providers/sponser_provider.dart';

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sponsorsList = ref.watch(sponsorsListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final translation = AppLocalizations.of(context)!;

    // Keep existing logic for fetching sponsors
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      final sponsorsNotifier = ref.read(sponsorsListProvider.notifier);
      Once.runCustom('sponsorsFetch', callback: () async {
        final sponsors = await FirebaseHelper.fetchSponsors();
        if (sponsorsNotifier.mounted) {
          sponsorsNotifier.state = sponsors;
        }
      }, duration: const Duration(days: 7));
    });
    log('sponsorsList: ${sponsorsList.length}');
    return Material(
      color: colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Text(
                translation.aboutSectionTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
            ),

            // 3. Scrollable Content
            Flexible(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo Section
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: AppLogo(withText: true, withVersion: true),
                      ),
                    ),

                    _buildSectionTitle(
                        context, translation.aboutPageDevelopersTitle),
                    _buildInfoCard(
                      context,
                      children: [
                        _buildRow(
                          context,
                          title: 'Santhosh D Subramani',
                          actions: [
                            _buildSocialIcon(
                              context,
                              icon: FontAwesomeIcons.chrome,
                              url: 'https://${Config.myWebsiteUrl}',
                            ),
                            _buildSocialIcon(
                              context,
                              icon: FontAwesomeIcons.github,
                              url: githubProfile,
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    if (sponsorsList.isNotEmpty) ...[
                      _buildSectionTitle(
                          context, translation.aboutPageSponsorsTitle),

                      _buildInfoCard(
                        context,
                        // No need for ternary check here, we know it's not empty
                        children: List.generate(sponsorsList.length, (index) {
                          final item = sponsorsList[index];
                          return Column(
                            children: [
                              ListTile(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                title: Text(item.name,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500)),
                                trailing: Text(
                                  item.price,
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                onTap: () => Utils.openUrl(item.link),
                              ),
                              // Add divider only if it's not the last item
                              if (index != sponsorsList.length - 1)
                                Divider(
                                  height: 1,
                                  indent: 16,
                                  endIndent: 16,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .outlineVariant
                                      .withValues(alpha: 0.5),
                                ),
                            ],
                          );
                        }),
                      ),

                      // Hide the bottom spacing too if the list is empty
                      const SizedBox(height: 24),
                    ],

                    _buildSectionTitle(context, 'Tools Used'),
                    _buildInfoCard(
                      context,
                      children: [
                        _buildRow(
                          context,
                          title: 'Shizuku by Rikka',
                          actions: [
                            _buildSocialIcon(
                              context,
                              icon: FontAwesomeIcons.chrome,
                              url: 'https://shizuku.rikka.app/',
                            ),
                          ],
                        ),
                        Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                        ),
                        _buildRow(
                          context,
                          title:
                              'Shizuku_Api (Flutter plugin)\nby santhoshDsubramani',
                          isMultiLine: true,
                          actions: [
                            _buildSocialIcon(
                              context,
                              icon: FontAwesomeIcons.chrome,
                              url: 'https://pub.dev/packages/shizuku_api',
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    _buildSectionTitle(context, translation.privacyPolicy),
                    _buildInfoCard(
                      context,
                      children: [
                        _buildRow(
                          context,
                          title: translation.privacyPolicy,
                          actions: [
                            _buildSocialIcon(
                              context,
                              icon: FontAwesomeIcons.shieldHalved,
                              url: privacyPolicyUrl,
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 32), // Bottom padding
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper for Section Titles
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  // Helper for the "Card" background
  Widget _buildInfoCard(BuildContext context,
      {required List<Widget> children}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(28),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  // Helper for rows with actions
  Widget _buildRow(BuildContext context,
      {required String title,
      required List<Widget> actions,
      bool isMultiLine = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          if (isMultiLine) const SizedBox(width: 8),
          Row(children: actions),
        ],
      ),
    );
  }

  // Helper for Social Icons
  Widget _buildSocialIcon(BuildContext context,
      {required FaIconData icon, required String url}) {
    return IconButton(
      icon: FaIcon(icon, size: 20),
      color: Theme.of(context).colorScheme.onSurfaceVariant,
      tooltip: url,
      onPressed: () => Utils.openUrl(url),
    );
  }
}
