import 'package:flutter_test/flutter_test.dart';

import 'package:mice_recruit/main.dart';

void main() {
  testWidgets('Home screen shows club title and CTA', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.textContaining('MICE 관광과'), findsWidgets);
    expect(find.textContaining('지원하기'), findsWidgets);
  });
}
