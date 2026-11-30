import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Common/utils.dart';
import 'package:systemappremover/l10n/app_localizations.dart';
import 'notification_provider.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    // Mark notifications as read once the user opens this screen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(notificationProvider.notifier).markAsRead();
    });
  }

  Color _getImportanceColor(String importance, BuildContext context) {
    switch (importance.toLowerCase()) {
      case 'high':
        return Colors.redAccent.shade700;
      case 'medium':
        return Colors.amber.shade800;
      case 'low':
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  IconData _getImportanceIcon(String importance) {
    switch (importance.toLowerCase()) {
      case 'high':
        return Icons.error_outline_rounded;
      case 'medium':
        return Icons.warning_amber_rounded;
      case 'low':
      default:
        return Icons.info_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final state = ref.watch(notificationProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          translation.notificationsTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: state.hasActiveNotification
              ? FadeInUp(
                  duration: const Duration(milliseconds: 400),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 600),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          Card(
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(
                                color: _getImportanceColor(
                                        state.importance, context)
                                    .withValues(alpha: 0.3),
                                width: 1.5,
                              ),
                            ),
                            color:
                                _getImportanceColor(state.importance, context)
                                    .withValues(alpha: 0.08),
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        _getImportanceIcon(state.importance),
                                        color: _getImportanceColor(
                                            state.importance, context),
                                        size: 28,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          state.importance.toUpperCase(),
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                            color: _getImportanceColor(
                                                state.importance, context),
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                      ),
                                      if (state.expiry.isNotEmpty)
                                        Text(
                                          translation
                                              .notificationUntil(state.expiry),
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: isDark
                                                ? Colors.white38
                                                : Colors.black38,
                                            fontSize: 10,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    state.title,
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    state.body,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.4,
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Divider(
                                    color: isDark
                                        ? Colors.white12
                                        : Colors.black12,
                                    height: 1,
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton.icon(
                                        onPressed: () {
                                          Clipboard.setData(ClipboardData(
                                              text:
                                                  "${state.title}\n\n${state.body}"));
                                          Utils.showSnackBar(context,
                                              translation.notificationCopied);
                                        },
                                        icon: const Icon(Icons.copy_rounded,
                                            size: 18),
                                        label:
                                            Text(translation.notificationCopy),
                                        style: TextButton.styleFrom(
                                          foregroundColor: _getImportanceColor(
                                              state.importance, context),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : FadeIn(
                  duration: const Duration(milliseconds: 600),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: theme.colorScheme.primaryContainer
                                .withValues(alpha: 0.2),
                          ),
                          child: Icon(
                            Icons.notifications_off_outlined,
                            size: 64,
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          translation.notificationsEmptyTitle,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          translation.notificationsEmptyBody,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.hintColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
