import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';

/// Dashboard displaying saved learning progress, activity results, and badges.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.state,
    this.onResetRequested,
  });

  final BazarioState state;
  final VoidCallback? onResetRequested;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final studied = state.studiedMarketIds.length;
    final totalMarkets = state.markets.length;
    final notesCount = state.fieldNotes.length;
    final results = state.activityResults;
    final avgPct = (state.averageAccuracy * 100).round();

    final badges = [
      (
        'Market Explorer',
        'Study at least 1 historic market',
        studied >= 1,
        Icons.explore_rounded,
      ),
      (
        'Field Chronicler',
        'Record at least 1 market observation',
        notesCount >= 1,
        Icons.edit_note_rounded,
      ),
      (
        'Activity Achiever',
        'Complete at least 1 market activity',
        results.isNotEmpty,
        Icons.quiz_rounded,
      ),
      (
        'Master Historian',
        'Study all $totalMarkets historic markets',
        studied >= totalMarkets && totalMarkets > 0,
        Icons.workspace_premium_rounded,
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Saved Progress',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Your historic market learning & activity results',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (onResetRequested != null)
              IconButton(
                tooltip: 'Manage progress',
                icon: const Icon(Icons.tune_rounded),
                onPressed: onResetRequested,
              ),
          ],
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.55,
          children: [
            _StatCard(
              label: 'Markets Studied',
              value: '$studied / $totalMarkets',
              icon: Icons.storefront_rounded,
            ),
            _StatCard(
              label: 'Field Notes',
              value: '$notesCount',
              icon: Icons.menu_book_rounded,
            ),
            _StatCard(
              label: 'Activities Done',
              value: '${results.length}',
              icon: Icons.check_circle_outline_rounded,
            ),
            _StatCard(
              label: 'Avg Accuracy',
              value: results.isEmpty ? '—' : '$avgPct%',
              icon: Icons.insights_rounded,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Learning Badges',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ...badges.map(
          (b) => Card(
            child: ListTile(
              leading: Icon(
                b.$4,
                color: b.$3
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
              ),
              title: Text(b.$1),
              subtitle: Text(b.$2),
              trailing: Icon(
                b.$3
                    ? Icons.verified_rounded
                    : Icons.lock_outline_rounded,
                color: b.$3
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Activity Results',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        if (results.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Complete an activity in the Activity tab to see your saved scores here.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          ...results.map(
            (r) => Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Text(
                    '${r.percentage}%',
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                title: Text(r.activityTitle),
                subtitle: Text(
                  '${r.score}/${r.totalQuestions} correct • ${r.eraFilter}',
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, size: 22, color: theme.colorScheme.primary),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
