import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shopshot/core/theme/app_theme.dart';
import 'package:shopshot/features/support/support_screen.dart';
import 'package:shopshot/shared/widgets/checker_background.dart';
import 'package:shopshot/widgets/chat_bubble.dart';

void main() {
  group('Help Assistant Style Tests', () {
    testWidgets('CheckerBackground builds in light theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(body: CheckerBackground()),
        ),
      );
      expect(find.byType(CheckerBackground), findsOneWidget);
      expect(find.byType(CustomPaint), findsOneWidget);
    });

    testWidgets('CheckerBackground builds in dark theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(body: CheckerBackground()),
        ),
      );
      expect(find.byType(CheckerBackground), findsOneWidget);
      expect(find.byType(CustomPaint), findsOneWidget);
    });

    testWidgets('ChatBubble user bubble builds in light theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: ChatBubble(text: 'Hello', isUser: true),
          ),
        ),
      );
      expect(find.text('Hello'), findsOneWidget);
      expect(find.byType(ChatBubble), findsOneWidget);
    });

    testWidgets('ChatBubble assistant bubble builds in light theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: ChatBubble(text: 'Hi there', isUser: false),
          ),
        ),
      );
      expect(find.text('Hi there'), findsOneWidget);
      expect(find.byType(ChatBubble), findsOneWidget);
    });

    testWidgets('ChatBubble user bubble builds in dark theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: ChatBubble(text: 'Hello', isUser: true),
          ),
        ),
      );
      expect(find.text('Hello'), findsOneWidget);
      expect(find.byType(ChatBubble), findsOneWidget);
    });

    testWidgets('ChatBubble assistant bubble builds in dark theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: ChatBubble(text: 'Hi there', isUser: false),
          ),
        ),
      );
      expect(find.text('Hi there'), findsOneWidget);
      expect(find.byType(ChatBubble), findsOneWidget);
    });

    testWidgets('SupportScreen builds with welcome message in light theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const SupportScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Help Assistant'), findsOneWidget);
      expect(find.text('Hi. Ask me how to use Shopspot, or about shops and products near you. I answer from the app\'s data only.'), findsOneWidget);
      expect(find.text('Replies come from the app\'s data only.'), findsOneWidget);
    });

    testWidgets('SupportScreen builds with welcome message in dark theme', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: const SupportScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Help Assistant'), findsOneWidget);
      expect(find.text('Hi. Ask me how to use Shopspot, or about shops and products near you. I answer from the app\'s data only.'), findsOneWidget);
      expect(find.text('Replies come from the app\'s data only.'), findsOneWidget);
    });
  });
}
