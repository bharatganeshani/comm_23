import 'package:flutter_test/flutter_test.dart';
import 'package:localbiz/app.dart';

void main() {
  testWidgets('LocalBiz setup smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('LocalBiz setup OK'), findsOneWidget);
  });
}
