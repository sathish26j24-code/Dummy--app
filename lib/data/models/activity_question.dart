import 'market_era.dart';

/// Multiple-choice question for historic market learning activities.
class ActivityQuestion {
  const ActivityQuestion({
    required this.id,
    required this.era,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final MarketEra era;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
