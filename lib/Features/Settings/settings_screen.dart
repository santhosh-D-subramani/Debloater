import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app_info/flutter_app_info.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/remote_config.dart';
import 'package:systemappremover/Common/diagnostics.dart';
import 'package:systemappremover/Common/utils.dart';
import 'package:systemappremover/Common/Widgets/adaptive_sheet.dart';
import 'package:systemappremover/Common/Widgets/initial_warning_widget.dart';
import 'package:systemappremover/Features/Home/Widget/home_tour.dart';
import 'package:systemappremover/Features/Home/Widget/initial_tutorial.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

import '../../Common/common.dart';
import '../../Common/routes.dart';
import '../../Common/shared_prefs_helper.dart';
import '../Home/Service/uad_api.dart';
import '../Home/home_provider.dart';
import '../../Common/Utils/logger.dart';

const _log = AppLogger('Settings');

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _customUadUrl = '';

  @override
  void initState() {
    super.initState();
    _customUadUrl =
        SharedPrefsHelper.prefs.getString(UadApi.customUrlKey) ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final isNonRecommendedWarningDismissed = ref
        .watch(SharedPrefsHelper.isNonRecommendedWarningDismissedPrefProvider);
    final isInitialWarningDismissed =
        ref.watch(SharedPrefsHelper.isWarningDismissedPrefProvider);
    final info = AppInfo.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        bottom: false, // Handle bottom safely manually
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  // --- 1. App Bar ---
                  SliverAppBar(
                    floating: true,
                    pinned: true,
                    centerTitle: true,
                    automaticallyImplyLeading: false,
                    title: Text(
                      translation.settingsTitle,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    surfaceTintColor: Colors.transparent,
                  ),

                  // --- 3. General Section ---
                  SliverToBoxAdapter(
                    child: _SectionHeader(title: translation.generalSectionTitle),
                  ),
                  SliverToBoxAdapter(
                    child: _SettingsGroup(
                      children: [
                        _SettingsTile(
                          title: translation.generalSectionDisplay,
                          icon: Icons.format_paint_rounded,
                          iconColor: Colors.purple,
                          onTap: () => Navigator.pushNamed(context, Routes.display),
                        ),
                        _SettingsTile(
                          title: translation.generalSectionLanguage,
                          icon: Icons.translate_rounded,
                          iconColor: Colors.blue,
                          onTap: () => Navigator.pushNamed(context, Routes.language),
                        ),
                        _SettingsTile(
                          title: 'Debloat List Source',
                          subtitle: _customUadUrl.isEmpty
                              ? 'Default (Official UAD-ng Git)'
                              : _customUadUrl,
                          icon: Icons.cloud_sync_rounded,
                          iconColor: Colors.teal,
                          onTap: _showUadUrlDialog,
                        ),
                      ],
                    ),
                  ),

                  // --- 4. About Section ---
                  SliverToBoxAdapter(
                    child: _SectionHeader(title: translation.aboutAndSupport),
                  ),
                  SliverToBoxAdapter(
                    child: _SettingsGroup(
                      children: [
                        _SettingsTile(
                          title: translation.aboutSectionTitle,
                          icon: Icons.info_outline_rounded,
                          iconColor: Colors.teal,
                          onTap: () => Navigator.pushNamed(context, Routes.about),
                        ),
                        _SettingsTile(
                          title: translation.interactiveTutorial,
                          icon: Icons.school_rounded,
                          iconColor: Colors.green,
                          onTap: () {
                            TourFlags.reset();
                            ref.read(homeTourRequestProvider.notifier).state = true;
                          },
                        ),
                        _SettingsTile(
                          title: translation.howItWorksTitle,
                          icon: Icons.lightbulb_outline_rounded,
                          iconColor: Colors.orange,
                          onTap: () => Navigator.pushNamed(
                            context,
                            Routes.initialTutorial,
                            arguments: InitialTutorial(enableClose: true),
                          ),
                        ),
                        _SettingsTile(
                          title: translation.safetyTipsTitle,
                          icon: Icons.health_and_safety_rounded,
                          iconColor: Colors.green,
                          onTap: () => showAdaptiveSheet<void>(
                            context: context,
                            builder: (_) =>
                                const InitialWarningWidget(fromSettings: true),
                          ),
                        ),
                        _SettingsSwitchTile(
                          title: translation.warnOnNonRecommendedTitle,
                          subtitle: translation.warnOnNonRecommendedSubtitle,
                          icon: Icons.shield_outlined,
                          iconColor: Colors.deepOrange,
                          value: !isNonRecommendedWarningDismissed,
                          onChanged: (enabled) async {
                            final dismissed = !enabled;
                            ref
                                .read(SharedPrefsHelper
                                    .isNonRecommendedWarningDismissedPrefProvider
                                    .notifier)
                                .update(dismissed);
                            await SharedPrefsHelper
                                .setNonRecommendedWarningDismissed(dismissed);
                          },
                        ),
                        if (isNonRecommendedWarningDismissed ||
                            isInitialWarningDismissed)
                          _SettingsTile(
                            title: translation.resetWarningsTitle,
                            icon: Icons.restart_alt_rounded,
                            iconColor: Colors.amber,
                            onTap: () async {
                              ref
                                  .read(SharedPrefsHelper
                                      .isNonRecommendedWarningDismissedPrefProvider
                                      .notifier)
                                  .update(false);
                              await SharedPrefsHelper
                                  .setNonRecommendedWarningDismissed(false);
                              ref
                                  .read(SharedPrefsHelper
                                      .isWarningDismissedPrefProvider
                                      .notifier)
                                  .update(false);
                              await SharedPrefsHelper.setWarningDismissed(false);
                              if (context.mounted) {
                                Utils.showSnackBar(
                                    context, translation.resetWarningsDone);
                              }
                            },
                          ),
                        _SettingsTile(
                          title: translation.aboutSectionHelpTitle,
                          icon: Icons.ondemand_video_rounded,
                          iconColor: Colors.redAccent,
                          onTap: () => Utils.openUrl('https://www.youtube.com/watch?v=${Config.ytVidUrl}'),
                        ),
                        _SettingsTile(
                          title: translation.aboutSectionHelpSiteTitle,
                          icon: Icons.web_rounded,
                          iconColor: Colors.lightBlue,
                          onTap: () => Utils.openUrl('https://${Config.docSiteUrl}'),
                        ),
                        _SettingsTile(
                          title: translation.privacyPolicy,
                          icon: Icons.privacy_tip_outlined,
                          iconColor: Colors.deepPurpleAccent,
                          onTap: () => Utils.openUrl(privacyPolicyUrl),
                        ),
                        _SettingsTile(
                          title: translation.copyDiagnosticsTitle,
                          icon: Icons.bug_report_outlined,
                          iconColor: Colors.blueGrey,
                          onTap: () async {
                            try {
                              await Diagnostics.copyToClipboard();
                              if (!context.mounted) return;
                              Utils.showSnackBar(
                                  context, translation.copyDiagnosticsDone);
                            } catch (e, st) {
                              _log.e('Failed to copy diagnostics', e, st);
                            }
                          },
                        ),
                        _SettingsTile(
                          title: translation.viewLogsTitle,
                          icon: Icons.terminal_rounded,
                          iconColor: Colors.grey,
                          onTap: () => Navigator.pushNamed(context, Routes.logs),
                        ),
                        _SettingsTile(
                          title: translation.aboutSectionDiscord,
                          icon: Icons.discord, 
                          iconColor: Colors.indigo,
                          onTap: () => Utils.openUrl(discordLink),
                        ),
                      ],
                    ),
                  ),

                  // --- 6. Footer (Version Info) ---
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      child: Column(
                        children: [
                          Text(
                            translation.aboutSectionNotice,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "v${info.package.versionWithoutBuild}",
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Bottom spacing for navigation bar
                   const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LOGIC & FUNCTIONS
  // ---------------------------------------------------------------------------

  Future<void> _showUadUrlDialog() async {
    final translation = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final controller = TextEditingController(text: _customUadUrl);
    final activeUrl = UadApi().effectiveUrl(SharedPrefsHelper.prefs);
    bool applyOverrides =
        SharedPrefsHelper.prefs.getBool(UadApi.applyOverridesKey) ?? true;
    String? errorMessage;
    bool isValidating = false;

    bool isCheckingAccessibility = true;
    ({bool isAccessible, String message})? accessibilityStatus;
    bool hasInitiatedProbe = false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          void probeAccessibility() {
            setDialogState(() {
              isCheckingAccessibility = true;
            });
            UadApi.checkUrlAccessibility(activeUrl).then((result) {
              if (ctx.mounted) {
                setDialogState(() {
                  isCheckingAccessibility = false;
                  accessibilityStatus = result;
                });
              }
            });
          }

          if (!hasInitiatedProbe) {
            hasInitiatedProbe = true;
            probeAccessibility();
          }

          return AlertDialog(
            icon: Icon(Icons.cloud_sync_rounded,
                color: colorScheme.primary, size: 28),
            title: const Text('Debloat List Source'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.link_rounded,
                                size: 18, color: colorScheme.primary),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _customUadUrl.isNotEmpty
                                    ? 'Active Custom Source'
                                    : 'Active Default Source',
                                style: Theme.of(ctx).textTheme.labelMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy_rounded, size: 18),
                              tooltip: 'Copy current URL',
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: activeUrl));
                                Utils.showSnackBar(
                                    context, 'Current URL copied to clipboard');
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        SelectableText(
                          activeUrl,
                          style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface,
                                fontFamily: 'monospace',
                              ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            if (isCheckingAccessibility) ...[
                              SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Checking accessibility...',
                                style: Theme.of(ctx).textTheme.labelSmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ] else if (accessibilityStatus != null) ...[
                              Icon(
                                accessibilityStatus!.isAccessible
                                    ? Icons.check_circle_rounded
                                    : Icons.error_outline_rounded,
                                size: 16,
                                color: accessibilityStatus!.isAccessible
                                    ? colorScheme.primary
                                    : colorScheme.error,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  accessibilityStatus!.isAccessible
                                      ? 'Online & Accessible'
                                      : 'Unreachable (${accessibilityStatus!.message})',
                                  style:
                                      Theme.of(ctx).textTheme.labelSmall?.copyWith(
                                            color: accessibilityStatus!.isAccessible
                                                ? colorScheme.primary
                                                : colorScheme.error,
                                            fontWeight: FontWeight.w600,
                                          ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.refresh_rounded, size: 16),
                                tooltip: 'Re-check status',
                                visualDensity: VisualDensity.compact,
                                onPressed: () => probeAccessibility(),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Set a custom raw JSON URL below or leave empty to use default:',
                    style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 12),
                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    labelText: 'Custom UAD List URL',
                    hintText: Config.defaultUadApiUrl,
                    hintStyle: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                        ),
                    helperText: 'Leave empty or tap reset to use default',
                    errorText: errorMessage,
                    border: const OutlineInputBorder(),
                    suffixIcon: controller.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setDialogState(() {
                                controller.clear();
                                errorMessage = null;
                              });
                            },
                          )
                        : IconButton(
                            icon: const Icon(Icons.paste_rounded),
                            tooltip: 'Insert official GitHub URL',
                            onPressed: () {
                              setDialogState(() {
                                controller.text = Config.defaultUadApiUrl;
                                errorMessage = null;
                              });
                            },
                          ),
                  ),
                  keyboardType: TextInputType.url,
                  enabled: !isValidating,
                ),
                const SizedBox(height: 16),
                const Divider(),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Apply App Safety Overrides'),
                  subtitle: Text(
                    'We apply extra device safety overrides from our end to prevent bootloops on sensitive vendor skins. Turn this off if you want 100% untouched upstream definitions.',
                    style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  value: applyOverrides,
                  onChanged: isValidating
                      ? null
                      : (val) {
                          setDialogState(() => applyOverrides = val);
                        },
                ),
                if (isValidating) ...[
                  const SizedBox(height: 16),
                  const Center(child: CircularProgressIndicator()),
                ],
              ],
            ),
          ),
          actions: [
            if (_customUadUrl.isNotEmpty)
              TextButton(
                onPressed: isValidating
                    ? null
                    : () async {
                        final api = UadApi();
                        await api.resetToDefault(SharedPrefsHelper.prefs);
                        if (!mounted) return;
                        ref.invalidate(uadListProvider);
                        setState(() => _customUadUrl = '');
                        if (ctx.mounted) {
                          Navigator.of(ctx).pop();
                        }
                        if (mounted) {
                          Utils.showSnackBar(
                              context, 'Reset to default debloat list');
                        }
                      },
                style:
                    TextButton.styleFrom(foregroundColor: colorScheme.error),
                child: const Text('Reset Default'),
              ),
            TextButton(
              onPressed: isValidating ? null : () => Navigator.of(ctx).pop(),
              child: Text(translation.cancel),
            ),
            FilledButton(
              onPressed: isValidating
                  ? null
                  : () async {
                      final url = controller.text.trim();
                      await SharedPrefsHelper.prefs
                          .setBool(UadApi.applyOverridesKey, applyOverrides);

                      if (url.isEmpty || url == Config.defaultUadApiUrl) {
                        final api = UadApi();
                        if (url.isEmpty) {
                          await api.resetToDefault(SharedPrefsHelper.prefs);
                          if (!mounted) return;
                          setState(() => _customUadUrl = '');
                        } else {
                          // Explicit official URL
                          await SharedPrefsHelper.prefs
                              .setString(UadApi.customUrlKey, url);
                          if (!mounted) return;
                          setState(() => _customUadUrl = url);
                        }
                        await SharedPrefsHelper.prefs
                            .setBool(UadApi.applyOverridesKey, applyOverrides);
                        if (!mounted) return;
                        ref.invalidate(uadListProvider);
                        if (ctx.mounted) {
                          Navigator.of(ctx).pop();
                        }
                        if (mounted) {
                          Utils.showSnackBar(
                            context,
                            applyOverrides
                                ? 'Settings saved with safety overrides'
                                : 'Settings saved (safety overrides disabled)',
                          );
                        }
                        return;
                      }

                      setDialogState(() {
                        isValidating = true;
                        errorMessage = null;
                      });

                      final api = UadApi();
                      final result = await api.setCustomUrl(
                          SharedPrefsHelper.prefs, url);

                      if (result.isSuccess) {
                        await SharedPrefsHelper.prefs
                            .setBool(UadApi.applyOverridesKey, applyOverrides);
                        if (!mounted) return;
                        ref.invalidate(uadListProvider);
                        setState(() => _customUadUrl = url);
                        if (ctx.mounted) {
                          Navigator.of(ctx).pop();
                        }
                        if (mounted) {
                          Utils.showSnackBar(
                            context,
                            'Custom list loaded: ${result.count} packages',
                          );
                        }
                      } else {
                        setDialogState(() {
                          isValidating = false;
                          errorMessage = result.error ?? 'Invalid UAD list';
                        });
                      }
                    },
              child: const Text('Save'),
            ),
          ],
        );
      },
    ),
  );
}

  /*
  void _showErrorDialog(String? message) {
    final translation = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(translation.error),
        content: Text(message ?? translation.unknownError),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(translation.ok))
        ],
      ),
    );
  }
  */
}

// -----------------------------------------------------------------------------
// UI WIDGETS (STYLES)
// -----------------------------------------------------------------------------

/// Max width of the Settings column on wide screens (includes 16dp gutters).
const double _settingsMaxWidth = 752;

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;

  const _SettingsGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    const outer = Radius.circular(28);
    const inner = Radius.circular(6);

    // M3 Expressive segmented list: tonal tiles separated by thin gaps, big
    // rounding on the group's outer corners and small rounding between tiles.
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _settingsMaxWidth - 32),
          child: Column(
            children: [
              for (var i = 0; i < children.length; i++)
                Padding(
                  padding: EdgeInsets.only(
                    bottom: i == children.length - 1 ? 0 : 2,
                  ),
                  child: Material(
                    color: colorScheme.surfaceContainer,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: i == 0 ? outer : inner,
                        bottom: i == children.length - 1 ? outer : inner,
                      ),
                    ),
                    child: children[i],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.title,
    this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            )
          : null,
      trailing: Icon(
        Icons.chevron_right_rounded,
        size: 22,
        color: Theme.of(context).disabledColor,
      ),
    );
  }
}

class _SettingsSwitchTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color iconColor;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingsSwitchTile({
    required this.title,
    this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      value: value,
      onChanged: onChanged,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      secondary: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            )
          : null,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _settingsMaxWidth),
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(32, 24, 16, 8),
            child: Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}