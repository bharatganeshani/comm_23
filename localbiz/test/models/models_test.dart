import 'package:test/test.dart';
import 'package:localbiz/models/shop_model.dart';
import 'package:localbiz/models/product_model.dart';
import 'package:localbiz/models/offer_model.dart';
import 'package:localbiz/models/enquiry_model.dart';

void main() {
  group('ShopModel.fromMap', () {
    test('parses all required fields from snake_case map', () {
      final map = {
        'id': 'shop-123',
        'owner_id': 'user-456',
        'shop_name': 'Test Shop',
        'category': 'Electronics',
      };

      final model = ShopModel.fromMap(map);

      expect(model.id, equals('shop-123'));
      expect(model.ownerId, equals('user-456'));
      expect(model.shopName, equals('Test Shop'));
      expect(model.category, equals('Electronics'));
    });

    test('handles null optional fields', () {
      final map = {
        'id': 'shop-123',
        'owner_id': 'user-456',
        'shop_name': 'Test Shop',
        'category': 'Electronics',
        'description': null,
        'address': null,
        'latitude': null,
        'longitude': null,
        'contact_number': null,
        'image_url': null,
        'is_active': null,
        'created_at': null,
      };

      final model = ShopModel.fromMap(map);

      expect(model.description, equals(''));
      expect(model.address, equals(''));
      expect(model.latitude, isNull);
      expect(model.longitude, isNull);
      expect(model.contactNumber, equals(''));
      expect(model.imageUrl, isNull);
      expect(model.isActive, isTrue);
      expect(model.createdAt, isNull);
    });

    test('parses numeric values from int and double', () {
      final map = {
        'id': 'shop-123',
        'owner_id': 'user-456',
        'shop_name': 'Test Shop',
        'category': 'Electronics',
        'latitude': 12.9716, // double
        'longitude': 77, // int
      };

      final model = ShopModel.fromMap(map);

      expect(model.latitude, equals(12.9716));
      expect(model.longitude, equals(77.0));
    });

    test('parses created_at from string', () {
      final map = {
        'id': 'shop-123',
        'owner_id': 'user-456',
        'shop_name': 'Test Shop',
        'category': 'Electronics',
        'created_at': '2024-01-15T10:30:00.000Z',
      };

      final model = ShopModel.fromMap(map);

      expect(
        model.createdAt,
        equals(DateTime.parse('2024-01-15T10:30:00.000Z')),
      );
    });
  });

  group('ProductModel.fromMap', () {
    test('parses all required fields from snake_case map', () {
      final map = {
        'id': 'prod-123',
        'shop_id': 'shop-456',
        'product_name': 'Test Product',
        'price': 99.99,
        'category': 'Electronics',
      };

      final model = ProductModel.fromMap(map);

      expect(model.id, equals('prod-123'));
      expect(model.shopId, equals('shop-456'));
      expect(model.productName, equals('Test Product'));
      expect(model.price, equals(99.99));
      expect(model.category, equals('Electronics'));
    });

    test('handles null optional fields', () {
      final map = {
        'id': 'prod-123',
        'shop_id': 'shop-456',
        'product_name': 'Test Product',
        'price': 50,
        'category': 'Electronics',
        'description': null,
        'image_url': null,
        'is_available': null,
        'created_at': null,
      };

      final model = ProductModel.fromMap(map);

      expect(model.description, equals(''));
      expect(model.imageUrl, isNull);
      expect(model.isAvailable, isTrue);
      expect(model.createdAt, isNull);
    });

    test('parses price from int and double', () {
      final map1 = {
        'id': 'prod-1',
        'shop_id': 'shop-1',
        'product_name': 'Product 1',
        'price': 100, // int
        'category': 'Electronics',
      };
      final map2 = {
        'id': 'prod-2',
        'shop_id': 'shop-1',
        'product_name': 'Product 2',
        'price': 99.99, // double
        'category': 'Electronics',
      };

      final model1 = ProductModel.fromMap(map1);
      final model2 = ProductModel.fromMap(map2);

      expect(model1.price, equals(100.0));
      expect(model2.price, equals(99.99));
    });

    test('defaults isAvailable to true when null', () {
      final map = {
        'id': 'prod-123',
        'shop_id': 'shop-456',
        'product_name': 'Test Product',
        'price': 100,
        'category': 'Electronics',
        'is_available': null,
      };

      final model = ProductModel.fromMap(map);
      expect(model.isAvailable, isTrue);
    });
  });

  group('OfferModel.fromMap', () {
    test('parses all required fields from snake_case map', () {
      final map = {
        'id': 'offer-123',
        'shop_id': 'shop-456',
        'vendor_id': 'vendor-789',
        'title': 'Summer Sale',
        'discount': '20% OFF',
        'valid_until': '2024-12-31',
      };

      final model = OfferModel.fromMap(map);

      expect(model.id, equals('offer-123'));
      expect(model.shopId, equals('shop-456'));
      expect(model.vendorId, equals('vendor-789'));
      expect(model.title, equals('Summer Sale'));
      expect(model.discount, equals('20% OFF'));
      expect(model.validUntil, equals(DateTime(2024, 12, 31)));
    });

    test('handles vendor_id from shops relation', () {
      final map = {
        'id': 'offer-123',
        'shop_id': 'shop-456',
        'shops': {'owner_id': 'vendor-from-shops'},
        'title': 'Summer Sale',
        'discount': '20% OFF',
        'valid_until': '2024-12-31',
      };

      final model = OfferModel.fromMap(map);
      expect(model.vendorId, equals('vendor-from-shops'));
    });

    test('defaults vendorId to empty string when both missing', () {
      final map = {
        'id': 'offer-123',
        'shop_id': 'shop-456',
        'title': 'Summer Sale',
        'discount': '20% OFF',
        'valid_until': '2024-12-31',
      };

      final model = OfferModel.fromMap(map);
      expect(model.vendorId, equals(''));
    });

    test('handles null optional fields', () {
      final map = {
        'id': 'offer-123',
        'shop_id': 'shop-456',
        'title': 'Summer Sale',
        'discount': '20% OFF',
        'valid_until': '2024-12-31',
        'description': null,
        'created_at': null,
      };

      final model = OfferModel.fromMap(map);

      expect(model.description, equals(''));
      expect(model.createdAt, isNull);
    });
  });

  group('EnquiryModel.fromMap', () {
    test('parses all required fields from snake_case map', () {
      final map = {
        'id': 'enq-123',
        'shop_id': 'shop-456',
        'customer_id': 'cust-789',
        'vendor_id': 'vend-101',
        'message': 'Hello, interested in your product.',
        'status': 'open',
        'created_at': '2024-06-15T10:30:00.000Z',
      };

      final model = EnquiryModel.fromMap(map);

      expect(model.id, equals('enq-123'));
      expect(model.shopId, equals('shop-456'));
      expect(model.customerId, equals('cust-789'));
      expect(model.vendorId, equals('vend-101'));
      expect(model.message, equals('Hello, interested in your product.'));
      expect(model.status, equals('open'));
      expect(
        model.createdAt,
        equals(DateTime.parse('2024-06-15T10:30:00.000Z')),
      );
    });

    test('handles null optional fields', () {
      final map = {
        'id': 'enq-123',
        'shop_id': 'shop-456',
        'customer_id': 'cust-789',
        'vendor_id': 'vend-101',
        'message': 'Hello',
        'status': null,
        'product_id': null,
        'product_name': null,
        'shop_name': null,
        'created_at': '2024-06-15T10:30:00.000Z',
      };

      final model = EnquiryModel.fromMap(map);

      expect(model.productId, isNull);
      expect(model.productName, isNull);
      expect(model.shopName, isNull);
      expect(model.status, equals('open')); // default
    });

    test('defaults status to open when null', () {
      final map = {
        'id': 'enq-123',
        'shop_id': 'shop-456',
        'customer_id': 'cust-789',
        'vendor_id': 'vend-101',
        'message': 'Hello',
        'status': null,
        'created_at': '2024-06-15T10:30:00.000Z',
      };

      final model = EnquiryModel.fromMap(map);
      expect(model.status, equals('open'));
    });
  });
}
