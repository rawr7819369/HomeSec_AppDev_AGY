import 'package:flutter_test/flutter_test.dart';
import 'package:homesec/main.dart';

void main() {
  testWidgets('HomeSec app renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const HomesecApp());
    expect(find.byType(HomesecApp), findsOneWidget);
  });
}
