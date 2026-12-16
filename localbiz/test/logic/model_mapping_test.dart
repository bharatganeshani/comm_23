import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/models/user_profile.dart';
import 'package:shopshot/models/shop_model.dart';
import 'package:shopshot/models/product_model.dart';
import 'package:shopshot/models/offer_model.dart';
import 'package:shopshot/models/enquiry_model.dart';
import 'package:shopshot/models/enquiry_reply_model.dart';

void main() {
  group('UserProfile mapping', () {
    test('fromMap maps snake_case to camelCase', () {
      final map = {
        'id': 'user-1',
        'full_name': 'John Doe',
        'email': 'john@example.com',
        'phone': '+1234567890',
        'role': 'vendor',
        'created_at': '2024-01-01T00:00:00Z',
      };

      final model = UserProfile.fromMap(map);

      expect(model.id, equals('user-1'));
      expect(model.fullName, equals('John Doe'));
      expect(model.email, equals('john@example.com'));
      expect(model.phone, equals('+1234567890'));
      expect(model.role, equals(UserRole.vendor));
      expect(model.createdAt, equals(DateTime.parse('2024-01-01T00:00:00Z')));
    });

    test('toMap returns snake_case keys', () {
      final model = UserProfile(
        id: 'user-1',
        fullName: 'John Doe',
        email: 'john@example.com',
        phone: '+1234567890',
        role: UserRole.vendor,
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final map = model.toMap();

      expect(map['id'], equals('user-1'));
      expect(map['full_name'], equals('John Doe'));
      expect(map['email'], equals('john@example.com'));
      expect(map['phone'], equals('+1234567890'));
      expect(map['role'], equals('vendor'));
      expect(map.containsKey('created_at'), isFalse);
    });

    test('nullable createdAt stays null', () {
      final model = UserProfile(
        id: 'user-1',
        fullName: 'John Doe',
        email: 'john@example.com',
        phone: '+1234567890',
        role: UserRole.vendor,
        createdAt: null,
      );

      final map = model.toMap();
      expect(map['created_at'], isNull);
    });
  });

  group('ShopModel mapping', () {
    test('fromMap maps snake_case to camelCase', () {
      final map = {
        'id': 'shop-1',
        'owner_id': 'user-1',
        'shop_name': 'Test Shop',
        'category': 'Food',
        'description': 'A test shop',
        'address': '123 Main St',
        'latitude': 12.34,
        'longitude': 56.78,
        'contact_number': '+1234567890',
        'image_url': 'https://example.com/image.jpg',
        'image_urls': [
          'https://example.com/img1.jpg',
          'https://example.com/img2.jpg',
        ],
        'is_active': true,
        'created_at': '2024-01-01T00:00:00Z',
      };

      final model = ShopModel.fromMap(map);

      expect(model.id, equals('shop-1'));
      expect(model.ownerId, equals('user-1'));
      expect(model.shopName, equals('Test Shop'));
      expect(model.category, equals('Food'));
      expect(model.description, equals('A test shop'));
      expect(model.address, equals('123 Main St'));
      expect(model.latitude, equals(12.34));
      expect(model.longitude, equals(56.78));
      expect(model.contactNumber, equals('+1234567890'));
      expect(model.imageUrl, equals('https://example.com/image.jpg'));
      expect(
        model.imageUrls,
        equals([
          'https://example.com/img1.jpg',
          'https://example.com/img2.jpg',
        ]),
      );
      expect(model.isActive, isTrue);
      expect(model.createdAt, equals(DateTime.parse('2024-01-01T00:00:00Z')));
    });

    test('toMap returns snake_case keys', () {
      final model = ShopModel(
        id: 'shop-1',
        ownerId: 'user-1',
        shopName: 'Test Shop',
        category: 'Food',
        description: 'A test shop',
        address: '123 Main St',
        latitude: 12.34,
        longitude: 56.78,
        contactNumber: '+1234567890',
        imageUrl: 'https://example.com/image.jpg',
        imageUrls: ['https://example.com/img1.jpg'],
        isActive: true,
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final map = model.toMap();

      expect(map['owner_id'], equals('user-1'));
      expect(map['shop_name'], equals('Test Shop'));
      expect(map['category'], equals('Food'));
      expect(map['description'], equals('A test shop'));
      expect(map['address'], equals('123 Main St'));
      expect(map['latitude'], equals(12.34));
      expect(map['longitude'], equals(56.78));
      expect(map['contact_number'], equals('+1234567890'));
      expect(map['image_url'], equals('https://example.com/image.jpg'));
      expect(map['image_urls'], equals(['https://example.com/img1.jpg']));
      expect(map['is_active'], isTrue);
      expect(map.containsKey('id'), isFalse);
      expect(map.containsKey('created_at'), isFalse);
    });

    test('nullable fields stay null', () {
      final model = ShopModel(
        id: 'shop-1',
        ownerId: 'user-1',
        shopName: 'Test Shop',
        category: 'Food',
        latitude: null,
        longitude: null,
        imageUrl: null,
      );

      final map = model.toMap();
      expect(map['latitude'], isNull);
      expect(map['longitude'], isNull);
      expect(map['image_url'], isNull);
    });
  });

  group('ProductModel mapping', () {
    test('fromMap maps product_name and is_available fields', () {
      final map = {
        'id': 'product-1',
        'shop_id': 'shop-1',
        'product_name': 'Test Product',
        'price': 9.99,
        'category': 'Electronics',
        'description': 'A test product',
        'image_url': 'https://example.com/image.jpg',
        'is_available': false,
        'created_at': '2024-01-01T00:00:00Z',
      };

      final model = ProductModel.fromMap(map);

      expect(model.id, equals('product-1'));
      expect(model.shopId, equals('shop-1'));
      expect(model.productName, equals('Test Product'));
      expect(model.price, equals(9.99));
      expect(model.category, equals('Electronics'));
      expect(model.description, equals('A test product'));
      expect(model.imageUrl, equals('https://example.com/image.jpg'));
      expect(model.isAvailable, isFalse);
      expect(model.createdAt, equals(DateTime.parse('2024-01-01T00:00:00Z')));
    });

    test('toMap returns snake_case product fields', () {
      final model = ProductModel(
        id: 'product-1',
        shopId: 'shop-1',
        productName: 'Test Product',
        price: 9.99,
        category: 'Electronics',
        description: 'A test product',
        imageUrl: 'https://example.com/image.jpg',
        isAvailable: false,
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final map = model.toMap();

      expect(map['shop_id'], equals('shop-1'));
      expect(map['product_name'], equals('Test Product'));
      expect(map['price'], equals(9.99));
      expect(map['category'], equals('Electronics'));
      expect(map['description'], equals('A test product'));
      expect(map['image_url'], equals('https://example.com/image.jpg'));
      expect(map['is_available'], isFalse);
      expect(map.containsKey('productName'), isFalse);
      expect(map.containsKey('isAvailable'), isFalse);
    });
  });

  group('OfferModel mapping', () {
    test('fromMap handles vendorId from joined shops', () {
      final map = {
        'id': 'offer-1',
        'shop_id': 'shop-1',
        'title': 'Test Offer',
        'discount': '20% off',
        'valid_until': '2024-12-31T23:59:59Z',
        'description': 'A test offer',
        'created_at': '2024-01-01T00:00:00Z',
        'shops': {'owner_id': 'user-1'},
      };

      final model = OfferModel.fromMap(map);

      expect(model.id, equals('offer-1'));
      expect(model.shopId, equals('shop-1'));
      expect(model.vendorId, equals('user-1'));
      expect(model.title, equals('Test Offer'));
      expect(model.discount, equals('20% off'));
      expect(model.validUntil, equals(DateTime.parse('2024-12-31T23:59:59Z')));
      expect(model.description, equals('A test offer'));
    });

    test('toMap does not include vendorId', () {
      final model = OfferModel(
        id: 'offer-1',
        shopId: 'shop-1',
        vendorId: 'user-1',
        title: 'Test Offer',
        discount: '20% off',
        validUntil: DateTime.parse('2024-12-31T23:59:59Z'),
        description: 'A test offer',
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final map = model.toMap();

      expect(map['shop_id'], equals('shop-1'));
      expect(map['title'], equals('Test Offer'));
      expect(map['discount'], equals('20% off'));
      expect(map['valid_until'], equals('2024-12-31T23:59:59.000Z'));
      expect(map.containsKey('vendor_id'), isFalse);
    });
  });

  group('EnquiryModel mapping', () {
    test('fromMap maps snake_case to camelCase', () {
      final map = {
        'id': 'enquiry-1',
        'shop_id': 'shop-1',
        'product_id': 'product-1',
        'customer_id': 'user-1',
        'vendor_id': 'user-2',
        'message': 'Test message',
        'status': 'open',
        'created_at': '2024-01-01T00:00:00Z',
        'shop_name': 'Test Shop',
      };

      final model = EnquiryModel.fromMap(map);

      expect(model.id, equals('enquiry-1'));
      expect(model.shopId, equals('shop-1'));
      expect(model.productId, equals('product-1'));
      expect(model.customerId, equals('user-1'));
      expect(model.vendorId, equals('user-2'));
      expect(model.message, equals('Test message'));
      expect(model.status, equals('open'));
      expect(model.createdAt, equals(DateTime.parse('2024-01-01T00:00:00Z')));
      expect(model.shopName, equals('Test Shop'));
      expect(model.productName, isNull);
    });

    test('fromMapWithJoins maps joined product data', () {
      final map = {
        'id': 'enquiry-1',
        'shop_id': 'shop-1',
        'product_id': 'product-1',
        'customer_id': 'user-1',
        'vendor_id': 'user-2',
        'message': 'Test message',
        'status': 'open',
        'created_at': '2024-01-01T00:00:00Z',
        'shops': {'shop_name': 'Test Shop'},
        'products': {'product_name': 'Test Product'},
      };

      final model = EnquiryModel.fromMapWithJoins(map);

      expect(model.shopName, equals('Test Shop'));
      expect(model.productName, equals('Test Product'));
    });

    test('toMap returns snake_case keys', () {
      final model = EnquiryModel(
        id: 'enquiry-1',
        shopId: 'shop-1',
        productId: 'product-1',
        customerId: 'user-1',
        vendorId: 'user-2',
        message: 'Test message',
        status: 'open',
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final map = model.toMap();

      expect(map['shop_id'], equals('shop-1'));
      expect(map['product_id'], equals('product-1'));
      expect(map['customer_id'], equals('user-1'));
      expect(map['vendor_id'], equals('user-2'));
      expect(map['message'], equals('Test message'));
      expect(map['status'], equals('open'));
      expect(map.containsKey('id'), isFalse);
      expect(map.containsKey('created_at'), isFalse);
    });

    test('nullable productId stays null in toMap', () {
      final model = EnquiryModel(
        id: 'enquiry-1',
        shopId: 'shop-1',
        productId: null,
        customerId: 'user-1',
        vendorId: 'user-2',
        message: 'Test message',
        status: 'open',
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final map = model.toMap();
      expect(map['product_id'], isNull);
    });
  });

  group('EnquiryReplyModel mapping', () {
    test('fromMap maps snake_case to camelCase', () {
      final map = {
        'id': 'reply-1',
        'enquiry_id': 'enquiry-1',
        'vendor_id': 'user-2',
        'sender_id': 'user-2',
        'sender_role': 'vendor',
        'message': 'Test reply',
        'created_at': '2024-01-01T00:00:00Z',
      };

      final model = EnquiryReplyModel.fromMap(map);

      expect(model.id, equals('reply-1'));
      expect(model.enquiryId, equals('enquiry-1'));
      expect(model.senderId, equals('user-2'));
      expect(model.senderRole, equals('vendor'));
      expect(model.message, equals('Test reply'));
      expect(model.createdAt, equals(DateTime.parse('2024-01-01T00:00:00Z')));
    });

    test('toMap returns snake_case keys', () {
      final model = EnquiryReplyModel(
        id: 'reply-1',
        enquiryId: 'enquiry-1',
        senderId: 'user-2',
        senderRole: 'customer',
        message: 'Test reply',
        createdAt: DateTime.parse('2024-01-01T00:00:00Z'),
      );

      final map = model.toMap();

      expect(map['enquiry_id'], equals('enquiry-1'));
      expect(map['sender_id'], equals('user-2'));
      expect(map['sender_role'], equals('customer'));
      expect(map['message'], equals('Test reply'));
      expect(map.containsKey('id'), isFalse);
      expect(map.containsKey('created_at'), isFalse);
    });
  });
}
