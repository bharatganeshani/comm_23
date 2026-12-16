import 'package:flutter_test/flutter_test.dart';
import 'package:shopshot/core/constants/app_constants.dart';

void main() {
  group('EventType constants', () {
    test('shopView matches database value', () {
      expect(EventType.shopView, equals('shop_view'));
    });

    test('productView matches database value', () {
      expect(EventType.productView, equals('product_view'));
    });

    test('offerView matches database value', () {
      expect(EventType.offerView, equals('offer_view'));
    });

    test('offerClick matches database value', () {
      expect(EventType.offerClick, equals('offer_click'));
    });

    test('enquiry matches database value', () {
      expect(EventType.enquiry, equals('enquiry'));
    });
  });

  group('EnquiryStatus constants', () {
    test('open matches database value', () {
      expect(EnquiryStatus.open, equals('open'));
    });

    test('replied matches database value', () {
      expect(EnquiryStatus.replied, equals('replied'));
    });
  });

  group('UserRole constants', () {
    test('customer matches database value', () {
      expect(UserRole.customer, equals('customer'));
    });

    test('vendor matches database value', () {
      expect(UserRole.vendor, equals('vendor'));
    });
  });

  group('Limits constants', () {
    test('enquiryMinChars is 10', () {
      expect(Limits.enquiryMinChars, equals(10));
    });

    test('enquiryMaxChars is 500', () {
      expect(Limits.enquiryMaxChars, equals(500));
    });

    test('replyMinChars is 1', () {
      expect(Limits.replyMinChars, equals(1));
    });

    test('replyMaxChars is 500', () {
      expect(Limits.replyMaxChars, equals(500));
    });

    test('listPageSize is 100', () {
      expect(Limits.listPageSize, equals(100));
    });

    test('mapMinZoom is 12', () {
      expect(Limits.mapMinZoom, equals(12));
    });

    test('nearbyRadiusMetres is 900', () {
      expect(Limits.nearbyRadiusMetres, equals(900));
    });
  });

  group('Buckets constants', () {
    test('shopImages matches database value', () {
      expect(Buckets.shopImages, equals('shop-images'));
    });

    test('productImages matches database value', () {
      expect(Buckets.productImages, equals('product-images'));
    });
  });

  group('Functions constants', () {
    test('supportAgent matches database value', () {
      expect(Functions.supportAgent, equals('support-agent'));
    });
  });
}