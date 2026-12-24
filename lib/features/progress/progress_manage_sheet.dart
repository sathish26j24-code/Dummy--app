import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';

/// Bottom sheet for viewing a study summary and resetting saved progress.
class ProgressManageSheet extends StatelessWidget {
  const ProgressManageSheet({super.key, required this.state});

  final BazarioState state;

  static Future<void> show(
    BuildContext context, {
    required BazarioState state,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (_) => ProgressManageSheet(state: state),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset all progress?'),
        content: const Text(
          'This will clear your studied markets, bookmarks, field notes, and activity scores.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await state.resetProgress();
      if (context.mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final avgPct = (state.averageAccuracy * 100).round();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Study Summary & Settings',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Studied markets: ${state.studiedMarketIds.length} / ${state.markets.length}',
                  ),
                  const SizedBox(height: 4),
                  Text('Bookmarked markets: ${state.bookmarkedMarketIds.length}'),
                  const SizedBox(height: 4),
                  Text('Recorded field notes: ${state.fieldNotes.length}'),
                  const SizedBox(height: 4),
                  Text(
                    'Completed activities: ${state.activityResults.length}'
                    '${state.activityResults.isEmpty ? '' : ' ($avgPct% avg)'}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _confirmReset(context),
            icon: Icon(Icons.delete_sweep_outlined, color: theme.colorScheme.error),
            label: Text(
              'Reset All Saved Progress',
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }
}
