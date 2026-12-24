import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bazario/core/state/bazario_state.dart';
import 'package:bazario/data/models/field_note.dart';
import 'package:bazario/data/models/market_era.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('BazarioState initializes with seeded markets and questions', () async {
    final state = BazarioState();
    await state.initialize();

    expect(state.isLoading, isFalse);
    expect(state.markets.length, 6);
    expect(state.questions.length, 10);
    expect(state.fieldNotes, isEmpty);
    expect(state.activityResults, isEmpty);
  });

  test('BazarioState adds, updates, and deletes field notes', () async {
    final state = BazarioState();
    await state.initialize();

    await state.addFieldNote(
      title: 'Silk Road Scales',
      era: MarketEra.silkRoad,
      category: NoteCategory.trade,
      content: 'Merchants used calibrated brass balances.',
      importance: 4,
      marketName: 'Samarkand Chorsu',
    );

    expect(state.fieldNotes.length, 1);
    final created = state.fieldNotes.first;
    expect(created.title, 'Silk Road Scales');
    expect(created.importance, 4);

    await state.updateFieldNote(created.copyWith(importance: 5));
    expect(state.fieldNotes.first.importance, 5);

    await state.deleteFieldNote(created.id);
    expect(state.fieldNotes, isEmpty);
  });

  test('BazarioState records activity results and computes accuracy', () async {
    final state = BazarioState();
    await state.initialize();

    await state.recordActivityResult(
      activityTitle: 'Medieval Markets',
      eraFilter: 'Medieval',
      score: 2,
      totalQuestions: 2,
    );
    await state.recordActivityResult(
      activityTitle: 'Ancient Markets',
      eraFilter: 'Ancient',
      score: 1,
      totalQuestions: 2,
    );

    expect(state.activityResults.length, 2);
    expect(state.averageAccuracy, closeTo(0.75, 0.001));

    await state.toggleStudied('trajan_market');
    expect(state.isStudied('trajan_market'), isTrue);

    await state.resetProgress();
    expect(state.activityResults, isEmpty);
    expect(state.studiedMarketIds, isEmpty);
  });
}
