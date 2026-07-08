import 'package:flutter_test/flutter_test.dart';

import 'package:traducam/main.dart';

void main() {
  testWidgets('HomeScreen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const TraducamApp());
    expect(find.text('HomeScreen'), findsOneWidget);
  });
}
