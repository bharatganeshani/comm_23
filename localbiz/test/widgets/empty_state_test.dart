import 'package:flutter_test/flutter_test.dart';
import 'package:localbiz/shared/widgets/empty_state_card.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('EmptyStateCard renders title and message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateCard(
            icon: Icons.store_outlined,
            title: 'No shops yet',
            subtitle: 'Local shops will appear here.',
          ),
        ),
      ),
    );

    expect(find.text('No shops yet'), findsOneWidget);
    expect(find.text('Local shops will appear here.'), findsOneWidget);
    expect(find.byIcon(Icons.store_outlined), findsOneWidget);
  });

  testWidgets('EmptyStateCard renders action when provided', (
    WidgetTester tester,
  ) async {
    bool actionPressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EmptyStateCard(
            icon: Icons.store_outlined,
            title: 'No shops yet',
            subtitle: 'Create your first shop.',
            action: ElevatedButton(
              onPressed: () => actionPressed = true,
              child: const Text('Create Shop'),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Create Shop'), findsOneWidget);

    await tester.tap(find.text('Create Shop'));
    expect(actionPressed, isTrue);
  });
}
