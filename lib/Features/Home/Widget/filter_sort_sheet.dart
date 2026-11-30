import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:systemappremover/Features/Home/home_provider.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

/// Whether the Home list is filtered by source or sorted away from the
/// default (used to badge the app-bar button).
bool homeFilterSortIsActive(String source, HomeSort sort) =>
    source != 'All' || sort != HomeSort.name;

String sourceLabel(String source, AppLocalizations translation) {
  switch (source) {
    case 'All':
      return translation.all;
    case 'Oem':
      return translation.sourceOem;
    case 'Google':
      return translation.sourceGoogle;
    case 'Aosp':
      return translation.sourceAosp;
    case 'Carrier':
      return translation.sourceCarrier;
    case 'Misc':
      return translation.sourceMisc;
    case 'Pending':
      return translation.sourcePending;
    default:
      return source;
  }
}

Future<void> showFilterSortSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => const _FilterSortSheet(),
  );
}

class _FilterSortSheet extends ConsumerWidget {
  const _FilterSortSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final translation = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final source = ref.watch(sourceFilterProvider);
    final sort = ref.watch(homeSortProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(translation.filterSheetTitle,
                      style: textTheme.titleLarge),
                ),
                TextButton(
                  onPressed: homeFilterSortIsActive(source, sort)
                      ? () {
                          ref.read(sourceFilterProvider.notifier).state = 'All';
                          ref.read(homeSortProvider.notifier).state =
                              HomeSort.name;
                        }
                      : null,
                  child: Text(translation.filterReset),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(translation.filterSourceTitle, style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final option in ['All', ...uadSources])
                  ChoiceChip(
                    label: Text(sourceLabel(option, translation)),
                    selected: source == option,
                    onSelected: (_) =>
                        ref.read(sourceFilterProvider.notifier).state = option,
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Text(translation.filterSortTitle, style: textTheme.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<HomeSort>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                    value: HomeSort.name,
                    icon: const Icon(Icons.sort_by_alpha_rounded),
                    label: Text(translation.sortByName)),
                ButtonSegment(
                    value: HomeSort.risk,
                    icon: const Icon(Icons.shield_rounded),
                    label: Text(translation.sortByRisk)),
              ],
              selected: {sort},
              onSelectionChanged: (v) =>
                  ref.read(homeSortProvider.notifier).state = v.first,
            ),
          ],
        ),
      ),
    );
  }
}
