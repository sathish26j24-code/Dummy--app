import 'workshop_category.dart';

/// A neighbourhood workshop organizer record maintained by residents.
class WorkshopOrganizer {
  const WorkshopOrganizer({
    required this.id,
    required this.name,
    required this.workshopTitle,
    required this.category,
    required this.neighbourhood,
    required this.contactInfo,
    required this.status,
    required this.notes,
    required this.updatedAt,
    this.isVerified = false,
  });

  final String id;
  final String name;
  final String workshopTitle;
  final WorkshopCategory category;
  final String neighbourhood;
  final String contactInfo;
  final OrganizerStatus status;
  final String notes;
  final DateTime updatedAt;
  final bool isVerified;

  WorkshopOrganizer copyWith({
    String? name,
    String? workshopTitle,
    WorkshopCategory? category,
    String? neighbourhood,
    String? contactInfo,
    OrganizerStatus? status,
    String? notes,
    DateTime? updatedAt,
    bool? isVerified,
  }) {
    return WorkshopOrganizer(
      id: id,
      name: name ?? this.name,
      workshopTitle: workshopTitle ?? this.workshopTitle,
      category: category ?? this.category,
      neighbourhood: neighbourhood ?? this.neighbourhood,
      contactInfo: contactInfo ?? this.contactInfo,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'workshopTitle': workshopTitle,
      'category': category.name,
      'neighbourhood': neighbourhood,
      'contactInfo': contactInfo,
      'status': status.name,
      'notes': notes,
      'updatedAt': updatedAt.toIso8601String(),
      'isVerified': isVerified,
    };
  }

  factory WorkshopOrganizer.fromJson(Map<String, dynamic> json) {
    return WorkshopOrganizer(
      id: json['id'] as String,
      name: json['name'] as String,
      workshopTitle: json['workshopTitle'] as String,
      category: WorkshopCategory.fromName(json['category'] as String? ?? 'repair'),
      neighbourhood: json['neighbourhood'] as String? ?? '',
      contactInfo: json['contactInfo'] as String? ?? '',
      status: OrganizerStatus.fromName(json['status'] as String? ?? 'active'),
      notes: json['notes'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      isVerified: json['isVerified'] as bool? ?? false,
    );
  }
}
