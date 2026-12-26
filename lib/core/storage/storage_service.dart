import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/follow_up_entry.dart';
import '../../data/models/workshop_organizer.dart';

/// Offline-first local persistence for Workiva backed by SharedPreferences.
class StorageService {
  StorageService({SharedPreferences? prefs}) {
    _prefs = prefs;
  }

  static const String _organizersKey = 'workiva_organizers_v1';
  static const String _followUpsKey = 'workiva_follow_ups_v1';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<List<WorkshopOrganizer>?> loadOrganizers() async {
    final prefs = await _instance();
    final raw = prefs.getString(_organizersKey);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => WorkshopOrganizer.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveOrganizers(List<WorkshopOrganizer> organizers) async {
    final prefs = await _instance();
    final encoded = jsonEncode(organizers.map((o) => o.toJson()).toList());
    await prefs.setString(_organizersKey, encoded);
  }

  Future<List<FollowUpEntry>?> loadFollowUps() async {
    final prefs = await _instance();
    final raw = prefs.getString(_followUpsKey);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => FollowUpEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFollowUps(List<FollowUpEntry> followUps) async {
    final prefs = await _instance();
    final encoded = jsonEncode(followUps.map((f) => f.toJson()).toList());
    await prefs.setString(_followUpsKey, encoded);
  }

  Future<void> clearAll() async {
    final prefs = await _instance();
    await prefs.remove(_organizersKey);
    await prefs.remove(_followUpsKey);
  }
}
