import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/features/enquiries/widgets/enquiry_sheet.dart';
import 'package:shopshot/l10n/app_localizations.dart';
import 'package:shopshot/models/shop_model.dart';
import 'package:shopshot/shared/widgets/shop_card.dart';
import 'package:shopshot/widgets/chat_bubble.dart';
import 'package:shopshot/widgets/language_button.dart';

void main() {
  for (final language in ['en', 'kn', 'hi']) {
    testWidgets('$language localization smoke test at 360 px', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(language),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const LanguageButton(),
                  ShopCard(
                    shop: ShopModel(
                      id: 'shop-1',
                      ownerId: 'vendor-1',
                      shopName: 'Corner Shop',
                      category: 'Grocery',
                    ),
                    distanceKm: 1.2,
                  ),
                  const EnquirySheet(
                    shopId: 'shop-1',
                    vendorId: 'vendor-1',
                    customerId: 'customer-1',
                    shopName: 'Corner Shop',
                  ),
                  Builder(
                    builder: (context) => ChatBubble(
                      text: AppLocalizations.of(context).assistantWelcome,
                      isUser: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      final l10n = AppLocalizations.of(tester.element(find.byType(LanguageButton)));
      expect(find.text(l10n.enquirySend), findsOneWidget);
      expect(find.text(l10n.assistantWelcome), findsOneWidget);
      expect(find.text('Corner Shop'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }
}
