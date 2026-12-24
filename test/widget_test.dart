import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bazario/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('BazarioApp renders 4-tab shell and explores a market',
      (tester) async {
    await tester.pumpWidget(const BazarioApp());
    await tester.pumpAndSettle();

    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Record'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);

    expect(find.text("Trajan's Market & Roman Forum"), findsOneWidget);
    await tester.tap(find.text("Trajan's Market & Roman Forum"));
    await tester.pumpAndSettle();

    expect(find.text('Mark Market as Studied'), findsOneWidget);
    await tester.tap(find.text('Mark Market as Studied'));
    await tester.pumpAndSettle();

    expect(find.text('Marked as Studied'), findsOneWidget);
  });

  testWidgets('User can record a field note and complete a quiz',
      (tester) async {
    await tester.pumpWidget(const BazarioApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Record'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).first,
      'Agora Stoa Shade',
    );
    await tester.enterText(
      find.byType(TextFormField).last,
      'Covered colonnades sheltered stalls from sun.',
    );
    await tester.ensureVisible(find.text('Save Observation'));
    await tester.tap(find.text('Save Observation'));
    await tester.pumpAndSettle();

    expect(find.text('Agora Stoa Shade'), findsOneWidget);

    await tester.tap(find.text('Activity'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Start').at(1));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 3'), findsOneWidget);
  });
}
