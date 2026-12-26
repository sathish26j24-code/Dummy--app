/// Workshop specialties offered by neighbourhood organizers.
enum WorkshopCategory {
  repair('Repair & Tools'),
  crafts('Crafts & Textiles'),
  tech('Electronics & Tech'),
  garden('Garden & Outdoors');

  const WorkshopCategory(this.label);
  final String label;

  static WorkshopCategory fromName(String name) {
    return WorkshopCategory.values.firstWhere(
      (c) => c.name == name,
      orElse: () => WorkshopCategory.repair,
    );
  }
}

/// Current coordination status of a workshop organizer.
enum OrganizerStatus {
  active('Active'),
  needsFollowUp('Needs Follow-Up'),
  scheduled('Scheduled'),
  paused('Paused');

  const OrganizerStatus(this.label);
  final String label;

  static OrganizerStatus fromName(String name) {
    return OrganizerStatus.values.firstWhere(
      (s) => s.name == name,
      orElse: () => OrganizerStatus.active,
    );
  }
}
