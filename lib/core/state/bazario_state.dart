import 'package:material_ui/material_ui.dart';
import '../../data/models/activity_question.dart';
import '../../data/models/activity_result.dart';
import '../../data/models/field_note.dart';
import '../../data/models/market_era.dart';
import '../../data/models/market_place.dart';
import '../../data/seed/historic_markets_seed.dart';
import '../storage/storage_service.dart';

/// Central application state for Bazario.
class BazarioState extends ChangeNotifier {
  BazarioState({StorageService? storage})
      : _storage = storage ?? StorageService();

  final StorageService _storage;

  final List<MarketPlace> _markets = HistoricMarketsSeed.markets;
  final List<ActivityQuestion> _questions = HistoricMarketsSeed.questions;

  List<FieldNote> _fieldNotes = [];
  List<ActivityResult> _activityResults = [];
  Set<String> _studiedMarketIds = {};
  Set<String> _bookmarkedMarketIds = {};
  bool _isLoading = true;

  List<MarketPlace> get markets => List.unmodifiable(_markets);
  List<ActivityQuestion> get questions => List.unmodifiable(_questions);
  List<FieldNote> get fieldNotes => List.unmodifiable(_fieldNotes);
  List<ActivityResult> get activityResults => List.unmodifiable(_activityResults);
  Set<String> get studiedMarketIds => Set.unmodifiable(_studiedMarketIds);
  Set<String> get bookmarkedMarketIds => Set.unmodifiable(_bookmarkedMarketIds);
  bool get isLoading => _isLoading;

  bool isStudied(String marketId) => _studiedMarketIds.contains(marketId);
  bool isBookmarked(String marketId) => _bookmarkedMarketIds.contains(marketId);

  double get averageAccuracy {
    if (_activityResults.isEmpty) return 0;
    final total = _activityResults.fold<double>(
      0,
      (sum, item) => sum + item.accuracy,
    );
    return total / _activityResults.length;
  }

  List<ActivityQuestion> questionsForEra(MarketEra? era) {
    if (era == null) return _questions;
    return _questions.where((q) => q.era == era).toList();
  }

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    _fieldNotes = await _storage.loadFieldNotes();
    _activityResults = await _storage.loadActivityResults();
    _studiedMarketIds = await _storage.loadStudiedMarketIds();
    _bookmarkedMarketIds = await _storage.loadBookmarkedMarketIds();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleStudied(String marketId) async {
    if (_studiedMarketIds.contains(marketId)) {
      _studiedMarketIds.remove(marketId);
    } else {
      _studiedMarketIds.add(marketId);
    }
    notifyListeners();
    await _storage.saveStudiedMarketIds(_studiedMarketIds);
  }

  Future<void> toggleBookmarked(String marketId) async {
    if (_bookmarkedMarketIds.contains(marketId)) {
      _bookmarkedMarketIds.remove(marketId);
    } else {
      _bookmarkedMarketIds.add(marketId);
    }
    notifyListeners();
    await _storage.saveBookmarkedMarketIds(_bookmarkedMarketIds);
  }

  Future<void> addFieldNote({
    required String title,
    required MarketEra era,
    required NoteCategory category,
    required String content,
    required int importance,
    String? marketName,
  }) async {
    final note = FieldNote(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      era: era,
      category: category,
      content: content.trim(),
      importance: importance.clamp(1, 5),
      createdAt: DateTime.now(),
      marketName: marketName?.trim().isEmpty == true ? null : marketName?.trim(),
    );
    _fieldNotes = [note, ..._fieldNotes];
    notifyListeners();
    await _storage.saveFieldNotes(_fieldNotes);
  }

  Future<void> updateFieldNote(FieldNote updated) async {
    _fieldNotes = _fieldNotes
        .map((n) => n.id == updated.id ? updated : n)
        .toList();
    notifyListeners();
    await _storage.saveFieldNotes(_fieldNotes);
  }

  Future<void> deleteFieldNote(String id) async {
    _fieldNotes = _fieldNotes.where((n) => n.id != id).toList();
    notifyListeners();
    await _storage.saveFieldNotes(_fieldNotes);
  }

  Future<void> recordActivityResult({
    required String activityTitle,
    required String eraFilter,
    required int score,
    required int totalQuestions,
  }) async {
    final result = ActivityResult(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      activityTitle: activityTitle,
      eraFilter: eraFilter,
      score: score,
      totalQuestions: totalQuestions,
      completedAt: DateTime.now(),
    );
    _activityResults = [result, ..._activityResults];
    notifyListeners();
    await _storage.saveActivityResults(_activityResults);
  }

  Future<void> resetProgress() async {
    _fieldNotes = [];
    _activityResults = [];
    _studiedMarketIds = {};
    _bookmarkedMarketIds = {};
    notifyListeners();
    await _storage.clearAll();
  }
}
