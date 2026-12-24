import 'package:flutter_test/flutter_test.dart';
import 'package:bazario/app.dart';

void main() {
  testWidgets('BazarioApp renders title', (WidgetTester tester) async {
    await tester.pumpWidget(const BazarioApp());
    expect(find.text('Bazario'), findsOneWidget);
  });
}
