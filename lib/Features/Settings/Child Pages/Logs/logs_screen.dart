import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../Common/Utils/logger.dart';
import '../../../../Common/Widgets/custom_list_tile.dart';
import '../../../../Common/diagnostics.dart';
import '../../../../l10n/app_localizations.dart';

/// Recent app events (see [LogBuffer]) with level filter, search, and copy /
/// share of the full diagnostic report.
class LogsScreen extends StatefulWidget {
  const LogsScreen({super.key});

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  static const _levels = ['ALL', 'DEBUG', 'INFO', 'WARN', 'ERROR'];

  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedLevel = 'ALL';
  bool _autoscroll = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    // Scrolling up away from the bottom pauses autoscroll; returning resumes it.
    final delta = _scrollController.position.maxScrollExtent -
        _scrollController.position.pixels;
    if (delta > 80 && _autoscroll) {
      setState(() => _autoscroll = false);
    } else if (delta <= 10 && !_autoscroll) {
      setState(() => _autoscroll = true);
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients && _autoscroll) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _copyReport() async {
    final translation = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(
        ClipboardData(text: await Diagnostics.buildReport()));
    messenger.showSnackBar(SnackBar(
      content: Text(translation.logsCopied),
      duration: const Duration(seconds: 2),
    ));
  }

  Future<void> _shareReport() async {
    await Share.share(await Diagnostics.buildReport(),
        subject: 'Debloater diagnostic report');
  }

  void _confirmClear() {
    final translation = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translation.logsClearTitle),
        content: Text(translation.logsClearBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(translation.cancel),
          ),
          TextButton(
            onPressed: () {
              LogBuffer().clear();
              Navigator.pop(dialogContext);
            },
            child: Text(translation.logsClearConfirm),
          ),
        ],
      ),
    );
  }

  Color _levelColor(String level) {
    switch (level) {
      case 'FATAL':
      case 'ERROR':
        return Colors.red;
      case 'WARN':
        return Colors.orange;
      case 'INFO':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: LogBuffer(),
      builder: (context, _) {
        final buffer = LogBuffer();
        final allEntries = buffer.entries;
        final filtered =
            buffer.filter(level: _selectedLevel, search: _searchQuery);

        if (_autoscroll) {
          WidgetsBinding.instance
              .addPostFrameCallback((_) => _scrollToBottom());
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(
              translation.logSectionTitle(filtered.length),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            surfaceTintColor: Colors.transparent,
            actions: [
              IconButton(
                icon: Icon(
                  _autoscroll
                      ? Icons.vertical_align_bottom_rounded
                      : Icons.vertical_align_center_rounded,
                  color: _autoscroll ? scheme.primary : theme.hintColor,
                ),
                tooltip: _autoscroll
                    ? translation.logsAutoscrollOn
                    : translation.logsAutoscrollOff,
                onPressed: () {
                  setState(() => _autoscroll = !_autoscroll);
                  if (_autoscroll) _scrollToBottom();
                },
              ),
              IconButton(
                icon: const Icon(Icons.copy_rounded),
                tooltip: translation.logsCopyTooltip,
                onPressed: _copyReport,
              ),
              IconButton(
                icon: const Icon(Icons.share_rounded),
                tooltip: translation.logsShareTooltip,
                onPressed: _shareReport,
              ),
              IconButton(
                icon: const Icon(Icons.delete_sweep_rounded),
                tooltip: translation.logsClearTooltip,
                onPressed: _confirmClear,
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => setState(() => _searchQuery = val),
                    decoration: InputDecoration(
                      hintText: translation.logsSearchHint,
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: theme.cardColor,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Row(
                    children: _levels.map((lvl) {
                      final isSelected = _selectedLevel == lvl;
                      final count = lvl == 'ALL'
                          ? allEntries.length
                          : allEntries.where((l) => l.level == lvl).length;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          selected: isSelected,
                          showCheckmark: false,
                          backgroundColor: theme.cardColor,
                          selectedColor: scheme.primaryContainer,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          onSelected: (_) =>
                              setState(() => _selectedLevel = lvl),
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (lvl != 'ALL') ...[
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: _levelColor(lvl),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                              ],
                              Text(lvl),
                              const SizedBox(width: 4),
                              Text(
                                '($count)',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isSelected
                                      ? scheme.onPrimaryContainer
                                      : theme.hintColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Expanded(
                  child: filtered.isEmpty
                      ? _EmptyState(
                          filtered: _searchQuery.isNotEmpty ||
                              _selectedLevel != 'ALL')
                      : ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: _LogTile(
                              entry: filtered[index],
                              color: _levelColor(filtered[index].level),
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
          floatingActionButton: !_autoscroll
              ? FloatingActionButton.small(
                  heroTag: null,
                  child: const Icon(Icons.arrow_downward_rounded),
                  onPressed: () {
                    setState(() => _autoscroll = true);
                    _scrollToBottom();
                  },
                )
              : null,
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  final bool filtered;
  const _EmptyState({required this.filtered});

  @override
  Widget build(BuildContext context) {
    final translation = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_rounded,
            size: 64,
            color: theme.disabledColor.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            translation.logsEmptyTitle,
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            filtered
                ? translation.logsEmptyFiltered
                : translation.logsEmptyIdle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
          ),
        ],
      ),
    );
  }
}

class _LogTile extends StatelessWidget {
  final LogEntry entry;
  final Color color;
  const _LogTile({required this.entry, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isError = entry.level == 'ERROR' || entry.level == 'FATAL';

    return CustomListTile(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration:
                      BoxDecoration(color: color, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text(
                  entry.formattedTime,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11,
                    color: theme.hintColor,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    entry.level,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: theme.dividerColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    entry.tag,
                    style: theme.textTheme.labelSmall
                        ?.copyWith(fontWeight: FontWeight.bold, fontSize: 10),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SelectableText(
              entry.message,
              style: TextStyle(
                fontSize: 12.5,
                fontFamily: 'monospace',
                color: isError ? scheme.error : scheme.onSurface,
              ),
            ),
            if (entry.error != null) ...[
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: scheme.error.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border:
                      Border.all(color: scheme.error.withValues(alpha: 0.2)),
                ),
                child: SelectableText(
                  entry.error!,
                  style: TextStyle(
                    fontSize: 11,
                    fontFamily: 'monospace',
                    color: scheme.error,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
