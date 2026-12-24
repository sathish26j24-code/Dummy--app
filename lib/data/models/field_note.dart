import 'market_era.dart';

/// Categories for user-recorded historic market life observations.
enum NoteCategory {
  trade('Trade & Currency'),
  architecture('Architecture & Layout'),
  social('Social & Daily Life'),
  goods('Goods & Crafts');

  const NoteCategory(this.label);
  final String label;

  static NoteCategory fromName(String name) {
    return NoteCategory.values.firstWhere(
      (c) => c.name == name,
      orElse: () => NoteCategory.trade,
    );
  }
}

/// A user-recorded observation or study note about historic market life.
class FieldNote {
  const FieldNote({
    required this.id,
    required this.title,
    required this.era,
    required this.category,
    required this.content,
    required this.importance,
    required this.createdAt,
    this.marketName,
  });

  final String id;
  final String title;
  final MarketEra era;
  final NoteCategory category;
  final String content;
  final int importance;
  final DateTime createdAt;
  final String? marketName;

  FieldNote copyWith({
    String? title,
    MarketEra? era,
    NoteCategory? category,
    String? content,
    int? importance,
    String? marketName,
  }) {
    return FieldNote(
      id: id,
      title: title ?? this.title,
      era: era ?? this.era,
      category: category ?? this.category,
      content: content ?? this.content,
      importance: importance ?? this.importance,
      createdAt: createdAt,
      marketName: marketName ?? this.marketName,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'era': era.id,
      'category': category.name,
      'content': content,
      'importance': importance,
      'createdAt': createdAt.toIso8601String(),
      'marketName': marketName,
    };
  }

  factory FieldNote.fromJson(Map<String, dynamic> json) {
    return FieldNote(
      id: json['id'] as String,
      title: json['title'] as String,
      era: MarketEra.fromId(json['era'] as String? ?? 'ancient'),
      category: NoteCategory.fromName(json['category'] as String? ?? 'trade'),
      content: json['content'] as String,
      importance: (json['importance'] as num?)?.toInt() ?? 3,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      marketName: json['marketName'] as String?,
    );
  }
}
