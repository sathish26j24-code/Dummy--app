import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bazario/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('WorkivaApp renders 3-tab shell and updates organizer status',
      (tester) async {
    await tester.pumpWidget(const WorkivaApp());
    await tester.pumpAndSettle();

    expect(find.text('Organizers'), findsOneWidget);
    expect(find.text('Follow-Ups'), findsOneWidget);
    expect(find.text('Summary'), findsOneWidget);

    expect(find.text('Oakwood Tool Library & Woodshop'), findsOneWidget);
    await tester.tap(find.text('Oakwood Tool Library & Woodshop'));
    await tester.pumpAndSettle();

    expect(find.text('Current Status'), findsOneWidget);
    await tester.tap(find.text('Needs Follow-Up'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Summary'));
    await tester.pumpAndSettle();
    expect(find.text('Status Summary'), findsOneWidget);
  });

  testWidgets('User can log a community follow-up', (tester) async {
    await tester.pumpWidget(const WorkivaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Follow-Ups'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).first,
      'Deliver folding tables',
    );
    await tester.ensureVisible(find.text('Save Follow-Up'));
    await tester.tap(find.text('Save Follow-Up'));
    await tester.pumpAndSettle();

    expect(find.text('Deliver folding tables'), findsOneWidget);
  });
}
