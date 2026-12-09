import 'package:flutter_test/flutter_test.dart';

import 'package:musafir/main.dart';

void main() {
  testWidgets(
    'Musafir displays login screen',
    (WidgetTester tester) async {

      await tester.pumpWidget(
        const MusafirApp(),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Sign in to MUSAFIR'),
        findsOneWidget,
      );

      expect(
        find.text('Continue as guest'),
        findsOneWidget,
      );
    },
  );
}