import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bazario/app.dart';

void main() {
  testWidgets('BazarioApp renders 4-tab navigation shell', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const BazarioApp());
    await tester.pumpAndSettle();

    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Record'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
  });
}
