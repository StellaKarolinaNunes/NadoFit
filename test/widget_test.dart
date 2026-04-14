import 'package:flutter_test/flutter_test.dart';
import 'package:surfbot_flutter/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SurfbotApp());

    // Verify that the title is present.
    expect(find.text('Escola de natação'), findsOneWidget);
  });
}
