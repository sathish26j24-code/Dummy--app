import 'package:material_ui/material_ui.dart';
import '../../data/models/follow_up_entry.dart';
import '../../data/models/workshop_category.dart';
import '../../data/models/workshop_organizer.dart';
import '../../data/seed/workiva_seed.dart';
import '../storage/storage_service.dart';

/// Central application state for Workiva.
class WorkivaState extends ChangeNotifier {
  WorkivaState({StorageService? storage})
      : _storage = storage ?? StorageService();

  final StorageService _storage;

  List<WorkshopOrganizer> _organizers = [];
  List<FollowUpEntry> _followUps = [];
  bool _isLoading = true;

  List<WorkshopOrganizer> get organizers => List.unmodifiable(_organizers);
  List<FollowUpEntry> get followUps => List.unmodifiable(_followUps);
  bool get isLoading => _isLoading;

  int countByStatus(OrganizerStatus status) =>
      _organizers.where((o) => o.status == status).length;

  int countFollowUpsByStatus(FollowUpStatus status) =>
      _followUps.where((f) => f.status == status).length;

  int get activeOrganizersCount => countByStatus(OrganizerStatus.active);
  int get needsFollowUpOrganizersCount =>
      countByStatus(OrganizerStatus.needsFollowUp);
  int get openFollowUpsCount => countFollowUpsByStatus(FollowUpStatus.open);
  int get inProgressFollowUpsCount =>
      countFollowUpsByStatus(FollowUpStatus.inProgress);
  int get resolvedFollowUpsCount =>
      countFollowUpsByStatus(FollowUpStatus.resolved);

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    final savedOrganizers = await _storage.loadOrganizers();
    final savedFollowUps = await _storage.loadFollowUps();

    _organizers = savedOrganizers ?? WorkivaSeed.organizers;
    _followUps = savedFollowUps ?? WorkivaSeed.followUps;

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addOrganizer({
    required String name,
    required String workshopTitle,
    required WorkshopCategory category,
    required String neighbourhood,
    required String contactInfo,
    required OrganizerStatus status,
    required String notes,
    bool isVerified = false,
  }) async {
    final organizer = WorkshopOrganizer(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.trim(),
      workshopTitle: workshopTitle.trim(),
      category: category,
      neighbourhood: neighbourhood.trim(),
      contactInfo: contactInfo.trim(),
      status: status,
      notes: notes.trim(),
      updatedAt: DateTime.now(),
      isVerified: isVerified,
    );
    _organizers = [organizer, ..._organizers];
    notifyListeners();
    await _storage.saveOrganizers(_organizers);
  }

  Future<void> updateOrganizer(WorkshopOrganizer updated) async {
    final stamped = updated.copyWith(updatedAt: DateTime.now());
    _organizers =
        _organizers.map((o) => o.id == stamped.id ? stamped : o).toList();
    notifyListeners();
    await _storage.saveOrganizers(_organizers);
  }

  Future<void> updateOrganizerStatus(
    String id,
    OrganizerStatus newStatus,
  ) async {
    _organizers = _organizers
        .map(
          (o) => o.id == id
              ? o.copyWith(status: newStatus, updatedAt: DateTime.now())
              : o,
        )
        .toList();
    notifyListeners();
    await _storage.saveOrganizers(_organizers);
  }

  Future<void> deleteOrganizer(String id) async {
    _organizers = _organizers.where((o) => o.id != id).toList();
    notifyListeners();
    await _storage.saveOrganizers(_organizers);
  }

  Future<void> addFollowUp({
    required String title,
    required String organizerName,
    required String neighbourhood,
    required String details,
    required FollowUpStatus status,
    required int priority,
  }) async {
    final entry = FollowUpEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      organizerName: organizerName.trim(),
      neighbourhood: neighbourhood.trim(),
      details: details.trim(),
      status: status,
      priority: priority.clamp(1, 5),
      updatedAt: DateTime.now(),
    );
    _followUps = [entry, ..._followUps];
    notifyListeners();
    await _storage.saveFollowUps(_followUps);
  }

  Future<void> updateFollowUp(FollowUpEntry updated) async {
    final stamped = updated.copyWith(updatedAt: DateTime.now());
    _followUps =
        _followUps.map((f) => f.id == stamped.id ? stamped : f).toList();
    notifyListeners();
    await _storage.saveFollowUps(_followUps);
  }

  Future<void> updateFollowUpStatus(
    String id,
    FollowUpStatus newStatus,
  ) async {
    _followUps = _followUps
        .map(
          (f) => f.id == id
              ? f.copyWith(status: newStatus, updatedAt: DateTime.now())
              : f,
        )
        .toList();
    notifyListeners();
    await _storage.saveFollowUps(_followUps);
  }

  Future<void> deleteFollowUp(String id) async {
    _followUps = _followUps.where((f) => f.id != id).toList();
    notifyListeners();
    await _storage.saveFollowUps(_followUps);
  }

  Future<void> resetToDefaults() async {
    await _storage.clearAll();
    _organizers = WorkivaSeed.organizers;
    _followUps = WorkivaSeed.followUps;
    notifyListeners();
  }

  String buildStatusSummaryText() {
    return 'Workiva Status Summary\n'
        '- Organizers: ${_organizers.length} total '
        '($activeOrganizersCount active, $needsFollowUpOrganizersCount need follow-up)\n'
        '- Community Follow-Ups: ${_followUps.length} total '
        '($openFollowUpsCount open, $inProgressFollowUpsCount in progress, '
        '$resolvedFollowUpsCount resolved)';
  }
}
