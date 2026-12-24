import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../../data/models/market_era.dart';

/// Hub for completing historic market learning activities.
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({
    super.key,
    required this.state,
    this.onStartQuiz,
  });

  final BazarioState state;
  final void Function(String title, MarketEra? era)? onStartQuiz;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final recent = state.activityResults;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text(
          'Market Activities',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Test your knowledge of historic market life and save your results',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        _ChallengeCard(
          title: 'All Eras Mastery Quiz',
          subtitle:
              '${state.questions.length} questions across Ancient, Silk Road, Medieval & Early Modern markets',
          icon: Icons.emoji_events_outlined,
          isPrimary: true,
          onStart: () => onStartQuiz?.call('All Eras Mastery Quiz', null),
        ),
        const SizedBox(height: 12),
        Text(
          'Focused Era Challenges',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ...MarketEra.values.map((era) {
          final count = state.questionsForEra(era).length;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _ChallengeCard(
              title: '${era.label} Markets',
              subtitle: '$count questions • ${era.period}',
              icon: Icons.history_edu_rounded,
              onStart: () => onStartQuiz?.call('${era.label} Markets', era),
            ),
          );
        }),
        if (recent.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            'Recent Results',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ...recent.take(3).map(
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
      ],
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onStart,
    this.isPrimary = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onStart;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: isPrimary ? theme.colorScheme.primaryContainer : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              icon,
              size: 32,
              color: isPrimary
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.primary,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isPrimary
                          ? theme.colorScheme.onPrimaryContainer
                          : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isPrimary
                          ? theme.colorScheme.onPrimaryContainer
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: onStart,
              child: const Text('Start'),
            ),
          ],
        ),
      ),
    );
  }
}
