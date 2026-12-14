import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localbiz/core/theme/palette.dart';
import 'package:localbiz/features/chatbot/screens/chat_screen.dart';
import 'package:localbiz/shared/widgets/checker_background.dart';

void main() {
  group('CheckerBackground', () {
    testWidgets('renders without error in light theme', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: const Scaffold(
            body: CheckerBackground(),
          ),
        ),
      );
      expect(find.byType(CheckerBackground), findsOneWidget);
    });

    testWidgets('renders without error in dark theme', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: const Scaffold(
            body: CheckerBackground(),
          ),
        ),
      );
      expect(find.byType(CheckerBackground), findsOneWidget);
    });
  });

  group('ChatScreen', () {
    testWidgets('builds in light theme with welcome message', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,
          ),
          home: const ChatScreen(),
        ),
      );

      expect(find.text('Help Assistant'), findsOneWidget);
      expect(
        find.text('Ask about shops and products near you. I only answer from the shop data in the app.'),
        findsOneWidget,
      );
      expect(find.text('Replies come from the app\'s data only.'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
      expect(find.text('Contact the team'), findsOneWidget);
    });

    testWidgets('builds in dark theme with welcome message', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,
          ),
          home: const ChatScreen(),
        ),
      );

      expect(find.text('Help Assistant'), findsOneWidget);
      expect(
        find.text('Ask about shops and products near you. I only answer from the shop data in the app.'),
        findsOneWidget,
      );
      expect(find.text('Replies come from the app\'s data only.'), findsOneWidget);
    });

    testWidgets('shows character counter in input bar', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,
          ),
          home: const ChatScreen(),
        ),
      );

      expect(find.text('0 / 500'), findsOneWidget);
    });
  });

  group('Palette colours', () {
    test('LightPalette has correct values', () {
      expect(LightPalette.background.value, 0xFFF5EFEB);
      expect(LightPalette.surface.value, 0xFFFFFFFF);
      expect(LightPalette.primary.value, 0xFF2F4156);
      expect(LightPalette.secondary.value, 0xFF5B7C99);
      expect(LightPalette.border.value, 0xFFC8D9E6);
    });

    test('DarkPalette has correct values', () {
      expect(DarkPalette.background.value, 0xFF0B0D10);
      expect(DarkPalette.surface.value, 0xFF1E2A33);
      expect(DarkPalette.primary.value, 0xFF364A5F);
      expect(DarkPalette.secondary.value, 0xFF7A93A8);
      expect(DarkPalette.text.value, 0xFFE8E6E1);
      expect(DarkPalette.border.value, 0xFF364A5F);
    });
  });
}