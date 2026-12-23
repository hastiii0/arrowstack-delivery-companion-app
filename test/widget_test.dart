import 'package:flutter_test/flutter_test.dart';

import 'package:delivery_companion/main.dart';

void main() {
  testWidgets('Driver dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DeliveryCompanionApp());

    // Verify that driver dashboard title is present.
    expect(find.text('SwiftRoute Driver'), findsOneWidget);
  });
}
