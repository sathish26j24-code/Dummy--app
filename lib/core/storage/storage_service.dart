import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/activity_result.dart';
import '../../data/models/field_note.dart';

/// Offline-first local persistence backed by SharedPreferences.
class StorageService {
  StorageService({SharedPreferences? prefs}) {
    _prefs = prefs;
  }

  static const String _notesKey = 'bazario_field_notes_v1';
  static const String _resultsKey = 'bazario_activity_results_v1';
  static const String _studiedKey = 'bazario_studied_markets_v1';
  static const String _bookmarkedKey = 'bazario_bookmarked_markets_v1';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<List<FieldNote>> loadFieldNotes() async {
    final prefs = await _instance();
    final raw = prefs.getString(_notesKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => FieldNote.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFieldNotes(List<FieldNote> notes) async {
    final prefs = await _instance();
    final encoded = jsonEncode(notes.map((n) => n.toJson()).toList());
    await prefs.setString(_notesKey, encoded);
  }

  Future<List<ActivityResult>> loadActivityResults() async {
    final prefs = await _instance();
    final raw = prefs.getString(_resultsKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => ActivityResult.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveActivityResults(List<ActivityResult> results) async {
    final prefs = await _instance();
    final encoded = jsonEncode(results.map((r) => r.toJson()).toList());
    await prefs.setString(_resultsKey, encoded);
  }

  Future<Set<String>> loadStudiedMarketIds() async {
    final prefs = await _instance();
    return (prefs.getStringList(_studiedKey) ?? const <String>[]).toSet();
  }

  Future<void> saveStudiedMarketIds(Set<String> ids) async {
    final prefs = await _instance();
    await prefs.setStringList(_studiedKey, ids.toList());
  }

  Future<Set<String>> loadBookmarkedMarketIds() async {
    final prefs = await _instance();
    return (prefs.getStringList(_bookmarkedKey) ?? const <String>[]).toSet();
  }

  Future<void> saveBookmarkedMarketIds(Set<String> ids) async {
    final prefs = await _instance();
    await prefs.setStringList(_bookmarkedKey, ids.toList());
  }

  Future<void> clearAll() async {
    final prefs = await _instance();
    await prefs.remove(_notesKey);
    await prefs.remove(_resultsKey);
    await prefs.remove(_studiedKey);
    await prefs.remove(_bookmarkedKey);
  }
}
