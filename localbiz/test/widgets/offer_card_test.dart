import 'package:flutter_test/flutter_test.dart';
import 'package:localbiz/shared/widgets/offer_card.dart';
import 'package:localbiz/models/offer_model.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('OfferCard shows Expired when valid_until is in the past', (WidgetTester tester) async {
    final pastDate = DateTime(2020, 1, 1);
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Expired Offer',
      discount: '50% OFF',
      validUntil: pastDate,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OfferCard(offer: offer),
        ),
      ),
    );

    expect(find.text('Expired Offer'), findsOneWidget);
    expect(find.text('50% OFF'), findsOneWidget);
    expect(find.text('Expired'), findsOneWidget);
    expect(find.text('Active'), findsNothing);
  });

  testWidgets('OfferCard shows Active when valid_until is today', (WidgetTester tester) async {
    final today = DateTime(2024, 6, 15, 12, 0, 0);
    final referenceDate = DateTime(2024, 6, 15, 12, 0, 0);
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Today Offer',
      discount: '20% OFF',
      validUntil: today,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OfferCard(offer: offer, referenceDate: referenceDate),
        ),
      ),
    );

    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Expired'), findsNothing);
  });

  testWidgets('OfferCard shows Active when valid_until is in the future', (WidgetTester tester) async {
    final futureDate = DateTime(2024, 12, 31);
    final referenceDate = DateTime(2024, 6, 15, 12, 0, 0);
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Future Offer',
      discount: '10% OFF',
      validUntil: futureDate,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OfferCard(offer: offer, referenceDate: referenceDate),
        ),
      ),
    );

    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Expired'), findsNothing);
  });

  testWidgets('OfferCard shows description when provided', (WidgetTester tester) async {
    final futureDate = DateTime(2024, 12, 31);
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Special Offer',
      discount: '25% OFF',
      description: 'Valid on all items',
      validUntil: futureDate,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OfferCard(offer: offer),
        ),
      ),
    );

    expect(find.text('Special Offer'), findsOneWidget);
    expect(find.text('Valid on all items'), findsOneWidget);
  });

  testWidgets('OfferCard shows Valid until date when no description', (WidgetTester tester) async {
    final futureDate = DateTime(2024, 12, 31);
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Year End Sale',
      discount: '30% OFF',
      validUntil: futureDate,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OfferCard(offer: offer),
        ),
      ),
    );

    expect(find.text('Year End Sale'), findsOneWidget);
    expect(find.text('Valid until 31 Dec 2024'), findsOneWidget);
  });
}