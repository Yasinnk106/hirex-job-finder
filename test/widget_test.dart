import 'package:flutter_test/flutter_test.dart';

import 'package:job_finder_app/main.dart';

void main() {
  testWidgets('HireX login screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const HireXApp());
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Find your next opportunity'), findsOneWidget);
  });
}
