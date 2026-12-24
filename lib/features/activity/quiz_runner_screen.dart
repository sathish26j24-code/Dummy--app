import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../../data/models/activity_question.dart';
import '../../data/models/market_era.dart';

/// Step-by-step interactive quiz activity with instant explanations.
class QuizRunnerScreen extends StatefulWidget {
  const QuizRunnerScreen({
    super.key,
    required this.title,
    required this.state,
    this.era,
  });

  final String title;
  final BazarioState state;
  final MarketEra? era;

  @override
  State<QuizRunnerScreen> createState() => _QuizRunnerScreenState();
}

class _QuizRunnerScreenState extends State<QuizRunnerScreen> {
  late final List<ActivityQuestion> _questions;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _questions = widget.state.questionsForEra(widget.era);
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final isCorrect = index == _questions[_currentIndex].correctIndex;
    setState(() {
      _selectedOption = index;
      if (isCorrect) _score++;
    });
  }

  Future<void> _next() async {
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
      return;
    }

    await widget.state.recordActivityResult(
      activityTitle: widget.title,
      eraFilter: widget.era?.label ?? 'All Eras',
      score: _score,
      totalQuestions: _questions.length,
    );
    if (mounted) {
      setState(() => _completed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(child: Text('No questions available for this era.')),
      );
    }

    if (_completed) {
      final pct = ((_score / _questions.length) * 100).round();
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        pct >= 70
                            ? Icons.emoji_events_rounded
                            : Icons.school_rounded,
                        size: 56,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Activity Complete!',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$_score of ${_questions.length} correct ($pct%)',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Your result has been saved to Progress.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.check_rounded),
                        label: const Text('Done'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final question = _questions[_currentIndex];
    final answered = _selectedOption != null;
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              LinearProgressIndicator(
                value: progress,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length}',
                    style: theme.textTheme.labelLarge,
                  ),
                  const Spacer(),
                  Chip(
                    label: Text(question.era.label),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                question.prompt,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(question.options.length, (i) {
                final isSelected = _selectedOption == i;
                final isCorrect = i == question.correctIndex;

                Color? cardColor;
                IconData? trailingIcon;
                if (answered) {
                  if (isCorrect) {
                    cardColor = Colors.green.withValues(alpha: 0.14);
                    trailingIcon = Icons.check_circle_rounded;
                  } else if (isSelected) {
                    cardColor = theme.colorScheme.errorContainer;
                    trailingIcon = Icons.cancel_rounded;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    color: cardColor,
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      title: Text(question.options[i]),
                      trailing: trailingIcon != null
                          ? Icon(
                              trailingIcon,
                              color: isCorrect
                                  ? Colors.green
                                  : theme.colorScheme.error,
                            )
                          : null,
                      onTap: answered ? null : () => _selectOption(i),
                    ),
                  ),
                );
              }),
              if (answered) ...[
                const SizedBox(height: 8),
                Card(
                  color: theme.colorScheme.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            question.explanation,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _next,
                  child: Text(
                    _currentIndex + 1 < _questions.length
                        ? 'Next Question'
                        : 'Finish & Save Result',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
