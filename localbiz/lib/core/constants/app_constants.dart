class EventType {
  static const shopView = 'shop_view';
  static const productView = 'product_view';
  static const offerView = 'offer_view';
  static const offerClick = 'offer_click';
  static const enquiry = 'enquiry';
}

class EnquiryStatus {
  static const open = 'open';
  static const replied = 'replied';
}

class UserRole {
  static const customer = 'customer';
  static const vendor = 'vendor';
}

class Limits {
  static const enquiryMinChars = 10;
  static const enquiryMaxChars = 500;
  static const replyMinChars = 1;
  static const replyMaxChars = 500;
  static const listPageSize = 100;
  static const mapMinZoom = 12;
  static const nearbyRadiusMetres = 900;
}

class Buckets {
  static const shopImages = 'shop-images';
  static const productImages = 'product-images';
}

class Functions {
  static const supportAgent = 'support-agent';
}