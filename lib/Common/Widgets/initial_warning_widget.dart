import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/shared_prefs_helper.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

class InitialWarningWidget extends ConsumerStatefulWidget {
  const InitialWarningWidget({
    super.key,
    this.fromSettings = false,
  });

  final bool fromSettings;

  @override
  ConsumerState<InitialWarningWidget> createState() => _InitialWarningWidgetState();
}

class _InitialWarningWidgetState extends ConsumerState<InitialWarningWidget> {
  late final ScrollController _scrollController;
  late bool _dontShowAgain;
  bool _canScrollMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_updateScrollIndicator);

    // Default to true for new prompts (so clicking "I Understand" confirms dismissal),
    // or keep the saved setting if opened from settings.
    _dontShowAgain = widget.fromSettings
        ? SharedPrefsHelper.isWarningDismissed
        : true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _updateScrollIndicator();
    });
  }

  void _updateScrollIndicator() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final hasMore = maxScroll > 20 && currentScroll < (maxScroll - 24);
    if (hasMore != _canScrollMore) {
      setState(() {
        _canScrollMore = hasMore;
      });
    }
  }

  void _scrollToBottom() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _handleDismiss() async {
    await SharedPrefsHelper.setWarningDismissed(_dontShowAgain);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top drag handle
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(top: 12, bottom: 4),
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                // Header row
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 12, 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation.warningTitle,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              translation.warningSubtitle,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: _handleDismiss,
                        icon: const Icon(Icons.close_rounded),
                        tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                      ),
                    ],
                  ),
                ),

                // Scroll Cue: informs users there is more content below
                if (_canScrollMore)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: _scrollToBottom,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 18,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              translation.warningScrollHint,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 18,
                              color: colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // Scrollable content
                Flexible(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 1. Connectivity Check
                        _WarningCard(
                          icon: Icons.cell_tower_rounded,
                          iconColor: colorScheme.onPrimaryContainer,
                          iconBgColor: colorScheme.primaryContainer,
                          title: translation.warningFirstItemTitle,
                          subtitle: translation.warningFirstItemSubtitle,
                          badges: [
                            _WarningBadge(
                              icon: Icons.signal_cellular_alt_rounded,
                              label: translation.warningBadgeMobileData,
                            ),
                            _WarningBadge(
                              icon: Icons.wifi_rounded,
                              label: translation.warningBadgeWifi,
                            ),
                            _WarningBadge(
                              icon: Icons.bluetooth_rounded,
                              label: translation.warningBadgeBluetooth,
                            ),
                            _WarningBadge(
                              icon: Icons.wifi_tethering_rounded,
                              label: translation.warningBadgeHotspot,
                            ),
                            _WarningBadge(
                              icon: Icons.location_on_rounded,
                              label: translation.warningBadgeLocation,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // 2. Backup App Data
                        _WarningCard(
                          icon: Icons.cloud_upload_rounded,
                          iconColor: colorScheme.onSecondaryContainer,
                          iconBgColor: colorScheme.secondaryContainer,
                          title: translation.warningSecondItemTitle,
                          subtitle: translation.warningSecondItemSubtitle,
                          badges: [
                            _WarningBadge(
                              icon: Icons.chat_bubble_outline_rounded,
                              label: translation.warningBadgeChats,
                            ),
                            _WarningBadge(
                              icon: Icons.perm_media_outlined,
                              label: translation.warningBadgePhotos,
                            ),
                            _WarningBadge(
                              icon: Icons.manage_accounts_outlined,
                              label: translation.warningBadgeAccounts,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // 3. Open-Source UAD & Dynamic Live Overrides
                        _WarningCard(
                          icon: Icons.hub_rounded,
                          iconColor: colorScheme.onTertiaryContainer,
                          iconBgColor: colorScheme.tertiaryContainer,
                          title: translation.warningUadOverridesTitle,
                          subtitle: translation.warningUadOverridesSubtitle,
                          badges: [
                            _WarningBadge(
                              icon: Icons.code_rounded,
                              label: translation.warningBadgeOpenSource,
                            ),
                            _WarningBadge(
                              icon: Icons.cloud_sync_rounded,
                              label: translation.warningBadgeLiveOverrides,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // 4. Debloat Selectively
                        _WarningCard(
                          icon: Icons.tune_rounded,
                          iconColor: colorScheme.primary,
                          iconBgColor: colorScheme.surfaceContainerHighest,
                          title: translation.warningThirdItemTitle,
                          subtitle: translation.warningThirdItemSubtitle,
                          badges: [
                            _WarningBadge(
                              icon: Icons.check_circle_outline_rounded,
                              label: translation.warningBadgeRecommended,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // 5. Disclaimer / Responsibility Note
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.shield_outlined,
                                color: colorScheme.primary,
                                size: 22,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      translation.warningFooterItemTitle,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      translation.warningFooterItemSubtitle,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                        height: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // 6. Checkbox to stop from popping up on startup
                        InkWell(
                          onTap: () {
                            setState(() {
                              _dontShowAgain = !_dontShowAgain;
                            });
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                              ),
                            ),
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
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        translation.warningDontShowAgainTitle,
                                        style: theme.textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: colorScheme.onSurface,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        translation.warningDontShowAgainSubtitle,
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
                // Bottom acknowledgment button
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: FilledButton(
                      onPressed: _handleDismiss,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        translation.warningGotItButton,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WarningCard extends StatelessWidget {
  const _WarningCard({
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
    required this.badges,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String title;
  final String subtitle;
  final List<_WarningBadge> badges;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Apple-style rounded squircle icon badge
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
                if (badges.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: badges,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WarningBadge extends StatelessWidget {
  const _WarningBadge({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3.5),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
