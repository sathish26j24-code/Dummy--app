/// Progress status of a neighbourhood follow-up or community need.
enum FollowUpStatus {
  open('Open'),
  inProgress('In Progress'),
  resolved('Resolved');

  const FollowUpStatus(this.label);
  final String label;

  static FollowUpStatus fromName(String name) {
    return FollowUpStatus.values.firstWhere(
      (s) => s.name == name,
      orElse: () => FollowUpStatus.open,
    );
  }
}

/// A community need or follow-up entry linked to a workshop organizer.
class FollowUpEntry {
  const FollowUpEntry({
    required this.id,
    required this.title,
    required this.organizerName,
    required this.neighbourhood,
    required this.details,
    required this.status,
    required this.priority,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String organizerName;
  final String neighbourhood;
  final String details;
  final FollowUpStatus status;
  final int priority;
  final DateTime updatedAt;

  FollowUpEntry copyWith({
    String? title,
    String? organizerName,
    String? neighbourhood,
    String? details,
    FollowUpStatus? status,
    int? priority,
    DateTime? updatedAt,
  }) {
    return FollowUpEntry(
      id: id,
      title: title ?? this.title,
      organizerName: organizerName ?? this.organizerName,
      neighbourhood: neighbourhood ?? this.neighbourhood,
      details: details ?? this.details,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'organizerName': organizerName,
      'neighbourhood': neighbourhood,
      'details': details,
      'status': status.name,
      'priority': priority,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory FollowUpEntry.fromJson(Map<String, dynamic> json) {
    return FollowUpEntry(
      id: json['id'] as String,
      title: json['title'] as String,
      organizerName: json['organizerName'] as String? ?? '',
      neighbourhood: json['neighbourhood'] as String? ?? '',
      details: json['details'] as String? ?? '',
      status: FollowUpStatus.fromName(json['status'] as String? ?? 'open'),
      priority: (json['priority'] as num?)?.toInt() ?? 3,
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
