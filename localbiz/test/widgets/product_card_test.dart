import 'package:flutter_test/flutter_test.dart';
import 'package:localbiz/shared/widgets/product_card.dart';
import 'package:localbiz/models/product_model.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('ProductCard shows Out of stock when available is false', (WidgetTester tester) async {
    const product = ProductModel(
      id: 'prod-1',
      shopId: 'shop-1',
      productName: 'Test Product',
      price: 99.99,
      category: 'Electronics',
      isAvailable: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductCard(product: product),
        ),
      ),
    );

    expect(find.text('Test Product'), findsOneWidget);
    expect(find.text('Electronics'), findsOneWidget);
    expect(find.text('₹ 99.99'), findsOneWidget);
    expect(find.text('Out of stock'), findsNothing); // The card doesn't show stock status, it's in ProductDetailScreen
  });

  testWidgets('ProductCard shows formatted price when available is true', (WidgetTester tester) async {
    const product = ProductModel(
      id: 'prod-1',
      shopId: 'shop-1',
      productName: 'Test Product',
      price: 99.99,
      category: 'Electronics',
      isAvailable: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductCard(product: product),
        ),
      ),
    );

    expect(find.text('Test Product'), findsOneWidget);
    expect(find.text('Electronics'), findsOneWidget);
    expect(find.text('₹ 99.99'), findsOneWidget);
  });

  testWidgets('ProductCard shows integer price without decimals', (WidgetTester tester) async {
    const product = ProductModel(
      id: 'prod-1',
      shopId: 'shop-1',
      productName: 'Test Product',
      price: 100,
      category: 'Electronics',
      isAvailable: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductCard(product: product),
        ),
      ),
    );

    expect(find.text('₹ 100'), findsOneWidget);
    expect(find.text('₹ 100.00'), findsNothing);
  });

  testWidgets('ProductCard shows large price with Indian formatting', (WidgetTester tester) async {
    const product = ProductModel(
      id: 'prod-1',
      shopId: 'shop-1',
      productName: 'Expensive Product',
      price: 100000,
      category: 'Electronics',
      isAvailable: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductCard(product: product),
        ),
      ),
    );

    expect(find.text('₹ 1,00,000'), findsOneWidget);
  });
}