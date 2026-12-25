import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/core/utils/formatters.dart';
import 'package:shopshot/models/offer_model.dart';
import 'package:shopshot/shared/widgets/offer_card.dart';

void main() {
  testWidgets('OfferCard shows title and discount', (WidgetTester tester) async {
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Weekend Sale',
      discount: '50% OFF',
      validUntil: DateTime.now().add(const Duration(days: 7)),
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: OfferCard(offer: offer))),
    );

    expect(find.text('Weekend Sale'), findsOneWidget);
    expect(find.text('50% OFF'), findsOneWidget);
  });

  testWidgets('OfferCard shows shop name when provided', (WidgetTester tester) async {
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      shopName: 'Fresh Mart',
      title: 'Today Offer',
      discount: '20% OFF',
      validUntil: DateTime.now(),
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: OfferCard(offer: offer))),
    );

    expect(find.text('Fresh Mart'), findsOneWidget);
    expect(find.text('Today Offer'), findsOneWidget);
    expect(find.text('20% OFF'), findsOneWidget);
  });

  testWidgets('OfferCard shows description when provided', (WidgetTester tester) async {
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Special Offer',
      discount: '25% OFF',
      description: 'Valid on all items',
      validUntil: DateTime.now().add(const Duration(days: 7)),
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: OfferCard(offer: offer))),
    );

    expect(find.text('Special Offer'), findsOneWidget);
    expect(find.text('Valid on all items'), findsOneWidget);
  });

  testWidgets('OfferCard shows Valid until date when no description', (WidgetTester tester) async {
    final futureDate = DateTime.now().add(const Duration(days: 7));
    final expectedDate = AppFormatters.formatDate(futureDate);
    final offer = OfferModel(
      id: 'offer-1',
      shopId: 'shop-1',
      vendorId: 'vendor-1',
      title: 'Year End Sale',
      discount: '30% OFF',
      validUntil: futureDate,
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: OfferCard(offer: offer))),
    );

    expect(find.text('Year End Sale'), findsOneWidget);
    expect(find.text('Valid until $expectedDate'), findsOneWidget);
  });
}
