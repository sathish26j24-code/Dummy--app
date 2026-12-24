/// Saved outcome of a completed learning activity.
class ActivityResult {
  const ActivityResult({
    required this.id,
    required this.activityTitle,
    required this.eraFilter,
    required this.score,
    required this.totalQuestions,
    required this.completedAt,
  });

  final String id;
  final String activityTitle;
  final String eraFilter;
  final int score;
  final int totalQuestions;
  final DateTime completedAt;

  double get accuracy =>
      totalQuestions == 0 ? 0 : (score / totalQuestions).clamp(0.0, 1.0);

  int get percentage => (accuracy * 100).round();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'activityTitle': activityTitle,
      'eraFilter': eraFilter,
      'score': score,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toIso8601String(),
    };
  }

  factory ActivityResult.fromJson(Map<String, dynamic> json) {
    return ActivityResult(
      id: json['id'] as String,
      activityTitle: json['activityTitle'] as String,
      eraFilter: json['eraFilter'] as String? ?? 'All Eras',
      score: (json['score'] as num).toInt(),
      totalQuestions: (json['totalQuestions'] as num).toInt(),
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
