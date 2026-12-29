// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get navHome => 'ಮುಖಪುಟ';

  @override
  String get navSearch => 'ಹುಡುಕಿ';

  @override
  String get navEnquiries => 'ವಿಚಾರಣೆಗಳು';

  @override
  String get navAnalytics => 'ವಿಶ್ಲೇಷಣೆ';

  @override
  String get navProfile => 'ಪ್ರೊಫೈಲ್';

  @override
  String get navMap => 'ನಕ್ಷೆ';

  @override
  String get navCatalogue => 'ಕ್ಯಾಟಲಾಗ್';

  @override
  String get navShop => 'ಅಂಗಡಿ';

  @override
  String get productItems => 'ಉತ್ಪನ್ನಗಳು';

  @override
  String get offerEdit => 'ಆಫರ್ ಸಂಪಾದಿಸಿ';

  @override
  String get commonChange => 'ಬದಲಿಸಿ';

  @override
  String get shopAddPhotos => 'ಅಂಗಡಿಯ ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get shopMapLocationVisible => 'ಸ್ಥಳವು ಗ್ರಾಹಕರ ನಕ್ಷೆಯಲ್ಲಿ ಕಾಣಿಸುತ್ತದೆ';

  @override
  String get shopMapLocationMissing =>
      'ಗ್ರಾಹಕರ ನಕ್ಷೆಯಲ್ಲಿ ಕಾಣಲು ನಕ್ಷೆ ಗುರುತು ಸೇರಿಸಿ';

  @override
  String shopCurrentLocation(String coordinates) {
    return 'ಪ್ರಸ್ತುತ ಸ್ಥಳ ($coordinates)';
  }

  @override
  String get shopCoordinatesCaptured =>
      'ನಿರ್ದೇಶಾಂಕಗಳನ್ನು ಪಡೆದುಕೊಂಡಿದೆ. ಗ್ರಾಹಕರಿಗೆ ತೋರಿಸಲು ರಸ್ತೆ ವಿಳಾಸ ಸೇರಿಸಿ.';

  @override
  String get shopLocationAdded => 'ನಿಮ್ಮ ಅಂಗಡಿಗೆ ಸ್ಥಳ ಸೇರಿಸಲಾಗಿದೆ.';

  @override
  String get shopLocationTimeout =>
      'ಸ್ಥಳ ಪಡೆಯಲು ಸಮಯ ಮೀರಿದೆ. ನಿಮ್ಮ ಬ್ರೌಸರ್ ಅಥವಾ ಸಾಧನದಲ್ಲಿ ಸ್ಥಳ ಅನುಮತಿ ನೀಡಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get shopTurnOnLocation => 'ಸ್ಥಳ ಸೇವೆಗಳನ್ನು ಆನ್ ಮಾಡಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get shopLocationUnavailable =>
      'ಸ್ಥಳ ಪಡೆಯಲಾಗಲಿಲ್ಲ. ಬ್ರೌಸರ್ ಅಥವಾ ಸಾಧನದಲ್ಲಿ ಅನುಮತಿ ನೀಡಿ. ವೆಬ್‌ನಲ್ಲಿ localhost ಅಥವಾ HTTPS ಬಳಸಿ.';

  @override
  String get shopLocationBlocked =>
      'ಸ್ಥಳ ಅನುಮತಿಯನ್ನು ನಿರ್ಬಂಧಿಸಲಾಗಿದೆ. ಬ್ರೌಸರ್ ಅಥವಾ ಸಿಸ್ಟಮ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಅದನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ.';

  @override
  String get shopLocationDenied => 'ಸ್ಥಳ ಅನುಮತಿಯನ್ನು ನಿರಾಕರಿಸಲಾಗಿದೆ.';

  @override
  String get commonNetworkRetry =>
      'ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get commonOperationFailed =>
      'ಆ ಕೆಲಸ ಪೂರ್ಣಗೊಳಿಸಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get shopCreatedSuccess => 'ಅಂಗಡಿ ರಚಿಸಲಾಗಿದೆ';

  @override
  String get shopUpdatedSuccess => 'ಅಂಗಡಿ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get shopSaveBlocked =>
      'ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಅಂಗಡಿಗಳ ಡೇಟಾಬೇಸ್ ನೀತಿಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String shopSaveFailed(String error) {
    return 'ಉಳಿಸುವಿಕೆ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get shopPreviewLabel => 'ನಿಮ್ಮ ಅಂಗಡಿಯ ಕಾರ್ಡ್';

  @override
  String shopPhotosAdded(String count) {
    return '$count ಅಂಗಡಿ ಫೋಟೋಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ';
  }

  @override
  String get shopGettingLocation => 'ಸ್ಥಳ ಪಡೆಯಲಾಗುತ್ತಿದೆ...';

  @override
  String get shopUseMyLocation => 'ನನ್ನ ಸ್ಥಳ ಬಳಸಿ';

  @override
  String get shopDescriptionHint => 'ನಿಮ್ಮ ಅಂಗಡಿಯ ಬಗ್ಗೆ ಗ್ರಾಹಕರಿಗೆ ತಿಳಿಸಿ';

  @override
  String get shopAddressHint => '123 ಮುಖ್ಯ ರಸ್ತೆ, ನಗರ';

  @override
  String get shopAddressInstruction =>
      'ಉಳಿಸಿದಾಗ ಈ ಅಂಗಡಿಯನ್ನು ನಕ್ಷೆಯಲ್ಲಿ ಹುಡುಕುತ್ತೇವೆ. ಸರಿಯಾದ ಸ್ಥಳಕ್ಕಾಗಿ ಪೂರ್ಣ ರಸ್ತೆ ವಿಳಾಸ ನಮೂದಿಸಿ.';

  @override
  String get shopNameHint => 'ನನ್ನ ಅಂಗಡಿ';

  @override
  String get shopCategoryLabel => 'ವರ್ಗ';

  @override
  String get categoryAll => 'ಎಲ್ಲಾ';

  @override
  String get categoryStationery => 'ಸ್ಟೇಷನರಿ';

  @override
  String get categoryClothing => 'ಬಟ್ಟೆ';

  @override
  String get categoryFootwear => 'ಪಾದರಕ್ಷೆ';

  @override
  String get categoryElectronics => 'ಎಲೆಕ್ಟ್ರಾನಿಕ್ಸ್';

  @override
  String get categoryGrocery => 'ದಿನಸಿ';

  @override
  String get categoryFood => 'ಆಹಾರ';

  @override
  String get categoryPharmacy => 'ಔಷಧಾಲಯ';

  @override
  String get categorySalon => 'ಸಲೂನ್';

  @override
  String get categoryOther => 'ಇತರೆ';

  @override
  String customerGreeting(String name) {
    return 'ನಮಸ್ಕಾರ, $name';
  }

  @override
  String get customerIntro =>
      'ನಿಮ್ಮ ಹತ್ತಿರದ ವಿಶ್ವಾಸಾರ್ಹ ಅಂಗಡಿಗಳು, ಉತ್ಪನ್ನಗಳು ಮತ್ತು ಆಫರ್‌ಗಳನ್ನು ಅನ್ವೇಷಿಸಿ.';

  @override
  String get customerExplore => 'ಅನ್ವೇಷಿಸಿ';

  @override
  String get customerLocationDenied =>
      'ಸ್ಥಳ ಅನುಮತಿ ಇಲ್ಲ. ದೂರವಿಲ್ಲದೆ ಎಲ್ಲಾ ಅಂಗಡಿಗಳನ್ನು ತೋರಿಸಲಾಗುತ್ತಿದೆ.';

  @override
  String get customerNoNearbyHelp =>
      'ಮಾರಾಟಗಾರರು Shopspotಗೆ ಸೇರಿದಂತೆ ಸ್ಥಳೀಯ ಅಂಗಡಿಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get customerNoNearbyFound => 'ಹತ್ತಿರದಲ್ಲಿ ಅಂಗಡಿಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get customerLocationUnavailable => 'ಸ್ಥಳ ಪಡೆಯಲಾಗಲಿಲ್ಲ';

  @override
  String get customerShowAllLocations => 'ಎಲ್ಲಾ ಅಂಗಡಿ ಸ್ಥಳಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get customerViewAll => 'ಎಲ್ಲವನ್ನೂ ನೋಡಿ';

  @override
  String get productCreatedSuccess => 'ಉತ್ಪನ್ನ ರಚಿಸಲಾಗಿದೆ';

  @override
  String get productUpdatedSuccess => 'ಉತ್ಪನ್ನ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get productSaveBlocked =>
      'ಉಳಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಉತ್ಪನ್ನಗಳ ಡೇಟಾಬೇಸ್ ನೀತಿಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String productSaveFailed(String error) {
    return 'ಉಳಿಸುವಿಕೆ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get productUploadProgress =>
      'ಚಿತ್ರ ಅಪ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ… 45 ಸೆಕೆಂಡುಗಳವರೆಗೆ ಬೇಕಾಗಬಹುದು.';

  @override
  String get productDescriptionHint => 'ನಿಮ್ಮ ಉತ್ಪನ್ನವನ್ನು ವಿವರಿಸಿ';

  @override
  String get productVisibleToCustomers => 'ಗ್ರಾಹಕರಿಗೆ ಗೋಚರಿಸಿ';

  @override
  String get productRequiredName => 'ಉತ್ಪನ್ನದ ಹೆಸರು';

  @override
  String get offerTitleHint => 'ಉದಾ., ಎಲ್ಲಾ ವಸ್ತುಗಳಿಗೆ 20% ರಿಯಾಯಿತಿ';

  @override
  String get offerTitleRequired => 'ಶೀರ್ಷಿಕೆ';

  @override
  String get offerDiscountHint => 'ಉದಾ., 20% ರಿಯಾಯಿತಿ';

  @override
  String get offerTermsHint => 'ನಿಯಮಗಳು ಮತ್ತು ಷರತ್ತುಗಳು...';

  @override
  String get offerCreatedSuccess => 'ಆಫರ್ ರಚಿಸಲಾಗಿದೆ';

  @override
  String get offerUpdatedSuccess => 'ಆಫರ್ ನವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String offerFailure(String error) {
    return 'ಆಫರ್ ಉಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get productNameHint => 'ಉದಾ., ನೀಲಿ ಟೀ-ಶರ್ಟ್';

  @override
  String get enquiryCustomerTitle => 'ಗ್ರಾಹಕರ ವಿಚಾರಣೆ';

  @override
  String get shopOwner => 'ಅಂಗಡಿ ಮಾಲೀಕರು';

  @override
  String enquiryToShopOwner(String recipient) {
    return '$recipient ಅವರಿಗೆ';
  }

  @override
  String enquiryForRecipient(String recipient) {
    return '$recipientಗಾಗಿ';
  }

  @override
  String get enquiryReplied => 'ಉತ್ತರಿಸಲಾಗಿದೆ';

  @override
  String get enquiryNeedsReply => 'ಉತ್ತರಿಸಬೇಕು';

  @override
  String get enquiryShopReplied => 'ಅಂಗಡಿ ಉತ್ತರಿಸಿದೆ';

  @override
  String get enquiryAwaitingReply => 'ಉತ್ತರಕ್ಕಾಗಿ ಕಾಯುತ್ತಿದೆ';

  @override
  String get enquiryReceived => 'ಸ್ವೀಕರಿಸಲಾಗಿದೆ';

  @override
  String get enquirySentStatus => 'ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String enquiryProductPrefix(String product) {
    return 'ಉತ್ಪನ್ನ: $product';
  }

  @override
  String offerValidUntilDate(String date) {
    return '$dateರವರೆಗೆ ಮಾನ್ಯ';
  }

  @override
  String get productAvailabilityLabel => 'ಲಭ್ಯವಿದೆ';

  @override
  String get supportAskJoe => 'ಜೋ ಅವರನ್ನು ಕೇಳಿ';

  @override
  String get locationNearbyMap => 'ಹತ್ತಿರದ ನಕ್ಷೆ';

  @override
  String customerLoadFailure(String error) {
    return 'ಡೇಟಾ ಲೋಡ್ ಆಗಲಿಲ್ಲ: $error';
  }

  @override
  String get customerNearbyShops => 'ಹತ್ತಿರದ ಅಂಗಡಿಗಳು';

  @override
  String get customerNoNearbyShops => 'ಇನ್ನೂ ಹತ್ತಿರದಲ್ಲಿ ಅಂಗಡಿಗಳಿಲ್ಲ';

  @override
  String get customerNearbyShopsHelp =>
      'ನಿಮ್ಮ ಸುತ್ತಲಿನ ಅಂಗಡಿಗಳನ್ನು ಹುಡುಕಲು ಸ್ಥಳ ಪ್ರವೇಶಕ್ಕೆ ಅನುಮತಿ ನೀಡಿ.';

  @override
  String get customerLatestProducts => 'ಇತ್ತೀಚಿನ ಉತ್ಪನ್ನಗಳು';

  @override
  String get customerNoProducts => 'ಇನ್ನೂ ಉತ್ಪನ್ನಗಳನ್ನು ಪಟ್ಟಿ ಮಾಡಿಲ್ಲ';

  @override
  String get customerLatestProductsHelp =>
      'ಸ್ಥಳೀಯ ಅಂಗಡಿಗಳ ಇತ್ತೀಚಿನ ವಸ್ತುಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get customerActiveOffers => 'ಸಕ್ರಿಯ ಆಫರ್‌ಗಳು';

  @override
  String get customerNoActiveOffers => 'ಈಗ ಸಕ್ರಿಯ ಆಫರ್‌ಗಳಿಲ್ಲ';

  @override
  String get customerOffersHelp =>
      'ಹತ್ತಿರದ ಅಂಗಡಿಗಳ ಆಫರ್‌ಗಳಿಗಾಗಿ ಮತ್ತೆ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get productNameLabel => 'ಉತ್ಪನ್ನದ ಹೆಸರು';

  @override
  String get productDescriptionLabel => 'ವಿವರಣೆ';

  @override
  String get productPriceLabel => 'ಬೆಲೆ';

  @override
  String get productUpdate => 'ಉತ್ಪನ್ನ ನವೀಕರಿಸಿ';

  @override
  String get productAdd => 'ಉತ್ಪನ್ನ ಸೇರಿಸಿ';

  @override
  String get offerTitleLabel => 'ಆಫರ್ ಶೀರ್ಷಿಕೆ';

  @override
  String get offerDiscountLabel => 'ರಿಯಾಯಿತಿ';

  @override
  String get offerDescriptionOptional => 'ವಿವರಣೆ (ಐಚ್ಛಿಕ)';

  @override
  String get offerUpdate => 'ಆಫರ್ ನವೀಕರಿಸಿ';

  @override
  String get offerAddAction => 'ಆಫರ್ ಸೇರಿಸಿ';

  @override
  String get shopNameLabel => 'ಅಂಗಡಿಯ ಹೆಸರು';

  @override
  String get shopDescriptionLabel => 'ವಿವರಣೆ';

  @override
  String get shopAddressLabel => 'ವಿಳಾಸ';

  @override
  String get shopContactLabel => 'ಸಂಪರ್ಕ ಸಂಖ್ಯೆ';

  @override
  String get shopCreateAction => 'ಅಂಗಡಿ ರಚಿಸಿ';

  @override
  String get shopUpdateAction => 'ಅಂಗಡಿ ನವೀಕರಿಸಿ';

  @override
  String get shopRemovePhoto => 'ಫೋಟೋ ತೆಗೆದುಹಾಕಿ';

  @override
  String shopImageReadFailure(String error) {
    return 'ಆ ಚಿತ್ರವನ್ನು ತೆರೆಯಲು ಅಥವಾ ಓದಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String get analyticsRefresh => 'ವಿಶ್ಲೇಷಣೆ ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String get analyticsFailed => 'ವಿಶ್ಲೇಷಣೆ ಲೋಡ್ ಆಗಲಿಲ್ಲ';

  @override
  String get analyticsNoActivity => 'ಇನ್ನೂ ಚಟುವಟಿಕೆ ಇಲ್ಲ';

  @override
  String get analyticsNoActivityHelp =>
      'ಗ್ರಾಹಕರು ನಿಮ್ಮ ಅಂಗಡಿಯನ್ನು ತೆರೆದಾಗ ವೀಕ್ಷಣೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get analyticsShopViews => 'ಅಂಗಡಿ ವೀಕ್ಷಣೆಗಳು';

  @override
  String get analyticsProductViews => 'ಉತ್ಪನ್ನ ವೀಕ್ಷಣೆಗಳು';

  @override
  String get analyticsOfferClicks => 'ಆಫರ್ ಕ್ಲಿಕ್‌ಗಳು';

  @override
  String get analyticsShopViews7Days => 'ಕಳೆದ 7 ದಿನಗಳ ಅಂಗಡಿ ವೀಕ್ಷಣೆಗಳು';

  @override
  String get analyticsTopProducts => 'ಜನಪ್ರಿಯ ಉತ್ಪನ್ನಗಳು';

  @override
  String get analyticsCustomerActions => 'ಗ್ರಾಹಕರು ಮಾಡುವ ಕೆಲಸಗಳು';

  @override
  String get analyticsOther => 'ಇತರೆ';

  @override
  String get analyticsBusiestHours => 'ಅತ್ಯಂತ ಚಟುವಟಿಕೆಯ ಗಂಟೆಗಳು';

  @override
  String analyticsViewsOn(String date) {
    return '$dateರ ವೀಕ್ಷಣೆಗಳು';
  }

  @override
  String analyticsViewsAt(String hour) {
    return '$hour:00ರ ವೀಕ್ಷಣೆಗಳು';
  }

  @override
  String get analyticsLoading => 'ವಿಶ್ಲೇಷಣೆ ಲೋಡ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get analyticsDemoBanner => 'ಡೆಮೊ ಡೇಟಾ — ಮುನ್ನೋಟಕ್ಕಾಗಿ ಮಾದರಿ ಚಟುವಟಿಕೆ';

  @override
  String get analyticsRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get analyticsEnquiryRate => 'ವಿಚಾರಣೆ ದರ';

  @override
  String get analyticsNoViews => 'ಇನ್ನೂ ವೀಕ್ಷಣೆಗಳಿಲ್ಲ';

  @override
  String analyticsEnquiriesOfViews(String enquiries, String views) {
    return '$enquiries ವಿಚಾರಣೆಗಳು / $views ಅಂಗಡಿ ವೀಕ್ಷಣೆಗಳು';
  }

  @override
  String get analyticsTapDay => 'ಘಟನೆಗಳನ್ನು ನೋಡಲು ದಿನವನ್ನು ಒತ್ತಿ';

  @override
  String get analyticsTapProduct =>
      'ಅದರ ವೀಕ್ಷಣೆಗಳನ್ನು ನೋಡಲು ಉತ್ಪನ್ನವನ್ನು ಒತ್ತಿ';

  @override
  String get analyticsTapSlice => 'ಆ ಪ್ರಕಾರದ ಘಟನೆಗಳನ್ನು ನೋಡಲು ಭಾಗವನ್ನು ಒತ್ತಿ';

  @override
  String get analyticsTapHour => 'ಆ ಸಮಯದ ಘಟನೆಗಳನ್ನು ನೋಡಲು ಗಂಟೆಯನ್ನು ಒತ್ತಿ';

  @override
  String get analyticsOfferViews => 'ಆಫರ್ ವೀಕ್ಷಣೆಗಳು';

  @override
  String get analyticsNoChartActivity =>
      'ಇನ್ನೂ ಚಟುವಟಿಕೆ ಇಲ್ಲ. ಗ್ರಾಹಕರು ನಿಮ್ಮ ಅಂಗಡಿಯನ್ನು ತೆರೆದಾಗ ವೀಕ್ಷಣೆಗಳು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get analyticsShopViewsCaption => 'ಅಂಗಡಿ ವೀಕ್ಷಣೆಗಳು';

  @override
  String get analyticsProductViewsCaption => 'ಉತ್ಪನ್ನ ವೀಕ್ಷಣೆಗಳು';

  @override
  String get analyticsEnquiriesCaption => 'ವಿಚಾರಣೆಗಳು';

  @override
  String analyticsEventCount(String count) {
    return '$count ಘಟನೆಗಳು';
  }

  @override
  String get analyticsLatest100 => 'ಇತ್ತೀಚಿನ 100 ಘಟನೆಗಳನ್ನು ತೋರಿಸಲಾಗುತ್ತಿದೆ.';

  @override
  String get analyticsNoEventsSelected => 'ಈ ಆಯ್ಕೆಗೆ ಘಟನೆಗಳಿಲ್ಲ.';

  @override
  String get mapZoomPrompt => 'ಹತ್ತಿರದ ಅಂಗಡಿಗಳನ್ನು ನೋಡಲು ಜೂಮ್ ಮಾಡಿ.';

  @override
  String get mapNoShopsNearby => 'ಈ ಪ್ರದೇಶದಲ್ಲಿ ಅಂಗಡಿಗಳಿಲ್ಲ';

  @override
  String get mapPanZoomPrompt =>
      'ಹತ್ತಿರದ ಅಂಗಡಿಗಳನ್ನು ಹುಡುಕಲು ನಕ್ಷೆಯನ್ನು ಸರಿಸಿ ಅಥವಾ ಜೂಮ್ ಮಾಡಿ.';

  @override
  String get commonTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get commonViewAll => 'ಎಲ್ಲವನ್ನೂ ನೋಡಿ';

  @override
  String searchFailure(String error) {
    return 'ಹುಡುಕಾಟ ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get searchNoProducts => 'ಉತ್ಪನ್ನಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get shopNoProductsYet => 'ಇನ್ನೂ ಉತ್ಪನ್ನಗಳಿಲ್ಲ';

  @override
  String get shopNoProductsHelp =>
      'ಮಾರಾಟಗಾರರು ಉತ್ಪನ್ನಗಳನ್ನು ಸೇರಿಸಿದಾಗ ಅವು ಇಲ್ಲಿ ಕಾಣಿಸುತ್ತವೆ.';

  @override
  String get shopNoOffers => 'ಯಾವುದೇ ಆಫರ್ ಲಭ್ಯವಿಲ್ಲ';

  @override
  String get shopNoOffersHelp => 'ಈ ಅಂಗಡಿಯ ಆಫರ್‌ಗಳಿಗಾಗಿ ಮತ್ತೆ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get navHelp => 'ಸಹಾಯ';

  @override
  String get authLogin => 'ಲಾಗಿನ್';

  @override
  String get authSignInFailure => 'ಸೈನ್ ಇನ್ ವಿಫಲವಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get authNetworkFailure =>
      'ಸೈನ್ ಇನ್ ಆಗಲಿಲ್ಲ. ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get authRegisterFailure => 'ನೋಂದಣಿ ವಿಫಲವಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get authRegisterNetworkFailure =>
      'ನೋಂದಣಿ ವಿಫಲವಾಗಿದೆ. ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get authResetFailure =>
      'ಪಾಸ್‌ವರ್ಡ್ ಮರುಹೊಂದಿಕೆ ಇಮೇಲ್ ಕಳುಹಿಸಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get authSignOutFailure => 'ಸೈನ್ ಔಟ್ ಆಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get authIncorrectCredentials => 'ಇಮೇಲ್ ಅಥವಾ ಪಾಸ್‌ವರ್ಡ್ ತಪ್ಪಾಗಿದೆ.';

  @override
  String get authVerifyBeforeSignIn =>
      'ಸೈನ್ ಇನ್ ಮಾಡುವ ಮೊದಲು ನಿಮ್ಮ ಇಮೇಲ್ ದೃಢೀಕರಿಸಿ.';

  @override
  String get authAccountExists => 'ಈ ಇಮೇಲ್‌ನಲ್ಲಿ ಈಗಾಗಲೇ ಖಾತೆ ಇದೆ.';

  @override
  String get authTooManyAttempts =>
      'ಹಲವು ಪ್ರಯತ್ನಗಳಾಗಿವೆ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get authUnknownFailure => 'ಏನೋ ತಪ್ಪಾಗಿದೆ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String validationRequired(String field) {
    return '$field ಅಗತ್ಯವಿದೆ';
  }

  @override
  String get validationEmailRequired => 'ಇಮೇಲ್ ಅಗತ್ಯವಿದೆ';

  @override
  String get validationEmailInvalid => 'ಮಾನ್ಯ ಇಮೇಲ್ ವಿಳಾಸ ನಮೂದಿಸಿ';

  @override
  String get validationPhoneRequired => 'ಫೋನ್ ಸಂಖ್ಯೆ ಅಗತ್ಯವಿದೆ';

  @override
  String get validationPhoneInvalid => 'ಮಾನ್ಯ ಫೋನ್ ಸಂಖ್ಯೆ ನಮೂದಿಸಿ';

  @override
  String get validationPasswordRequired => 'ಪಾಸ್‌ವರ್ಡ್ ಅಗತ್ಯವಿದೆ';

  @override
  String validationPasswordMin(String count) {
    return 'ಪಾಸ್‌ವರ್ಡ್ ಕನಿಷ್ಠ $count ಅಕ್ಷರಗಳಿರಬೇಕು';
  }

  @override
  String get validationConfirmPassword => 'ದಯವಿಟ್ಟು ಪಾಸ್‌ವರ್ಡ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get validationPasswordMismatch => 'ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ';

  @override
  String get validationPriceRequired => 'ಬೆಲೆ ಅಗತ್ಯವಿದೆ';

  @override
  String get validationPriceInvalid => 'ಮಾನ್ಯ ಧನಾತ್ಮಕ ಬೆಲೆ ನಮೂದಿಸಿ';

  @override
  String get validationMessageRequired => 'ಸಂದೇಶ ಅಗತ್ಯವಿದೆ';

  @override
  String validationEnquiryMin(String count) {
    return 'ಅಂಗಡಿಗೆ ನಿಮ್ಮ ಅಗತ್ಯ ತಿಳಿಯಲು ಕನಿಷ್ಠ $count ಅಕ್ಷರಗಳನ್ನು ನಮೂದಿಸಿ.';
  }

  @override
  String get validationReplyRequired => 'ಉತ್ತರ ಅಗತ್ಯವಿದೆ';

  @override
  String validationReplyMin(String count) {
    return 'ಉತ್ತರ ಕನಿಷ್ಠ $count ಅಕ್ಷರಗಳಿರಬೇಕು.';
  }

  @override
  String validationMaxChars(String count) {
    return '$count ಅಕ್ಷರಗಳಿಗಿಂತ ಕಡಿಮೆ ಇರಲಿ.';
  }

  @override
  String get authRegister => 'ನೋಂದಣಿ';

  @override
  String get authEmail => 'ಇಮೇಲ್';

  @override
  String get authPassword => 'ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get authConfirmPassword => 'ಪಾಸ್‌ವರ್ಡ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get authForgotPassword => 'ಪಾಸ್‌ವರ್ಡ್ ಮರೆತಿರಾ?';

  @override
  String get authSignIn => 'ಸೈನ್ ಇನ್';

  @override
  String get authSignOut => 'ಸೈನ್ ಔಟ್';

  @override
  String get authCreateAccount => 'ಖಾತೆ ರಚಿಸಿ';

  @override
  String get authChooseRole => 'ನಿಮ್ಮ ಪಾತ್ರವನ್ನು ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get authCustomer => 'ಗ್ರಾಹಕ';

  @override
  String get authVendor => 'ಮಾರಾಟಗಾರ';

  @override
  String get authName => 'ಹೆಸರು';

  @override
  String get authPhone => 'ದೂರವಾಣಿ ಸಂಖ್ಯೆ';

  @override
  String get authWelcomeBack => 'ಮತ್ತೆ ಸ್ವಾಗತ';

  @override
  String get authLoginSubtitle =>
      'Shopspot ಮಾರುಕಟ್ಟೆಗೆ ಮುಂದುವರಿಯಲು ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get authRegisterSubtitle =>
      'ಗ್ರಾಹಕ ಅಥವಾ ಸ್ಥಳೀಯ ಮಾರಾಟಗಾರರಾಗಿ Shopspot ಸೇರಿ.';

  @override
  String get authCreateYourAccount => 'ನಿಮ್ಮ ಖಾತೆ ರಚಿಸಿ';

  @override
  String get authDontHaveAccount => 'ಖಾತೆ ಇಲ್ಲವೇ? ';

  @override
  String get authVerifyEmail => 'ನಿಮ್ಮ ಇಮೇಲ್ ಪರಿಶೀಲಿಸಿ';

  @override
  String authVerifyEmailBody(String email) {
    return 'ಪರಿಶೀಲನೆ ಲಿಂಕ್ ಅನ್ನು $email ಗೆ ಕಳುಹಿಸಿದ್ದೇವೆ. ಇಮೇಲ್ ಪರಿಶೀಲಿಸಿ ನಂತರ ಸೈನ್ ಇನ್ ಮಾಡಿ.';
  }

  @override
  String get authOk => 'ಸರಿ';

  @override
  String get authResetLinkSent => 'ಮರುಹೊಂದಿಸುವ ಲಿಂಕ್ ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String authResetInstructions(String email) {
    return 'ಪಾಸ್‌ವರ್ಡ್ ಮರುಹೊಂದಿಸುವ ಸೂಚನೆಗಳಿಗಾಗಿ $email ಪರಿಶೀಲಿಸಿ.';
  }

  @override
  String get authResetPassword => 'ಪಾಸ್‌ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ';

  @override
  String get authResetSubtitle =>
      'ನಿಮ್ಮ ಖಾತೆಯ ಇಮೇಲ್ ನೀಡಿ; ಮರುಹೊಂದಿಸುವ ಲಿಂಕ್ ಕಳುಹಿಸುತ್ತೇವೆ.';

  @override
  String get authEmailExample => 'you@example.com';

  @override
  String get authEnterPassword => 'ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ';

  @override
  String get authFullNameExample => 'ಅಲೆಕ್ಸ್ ಜಾನ್ಸನ್';

  @override
  String get authPhoneExample => '+91 98765 43210';

  @override
  String get authAtLeast6 => 'ಕನಿಷ್ಠ 6 ಅಕ್ಷರಗಳು';

  @override
  String get authReenterPassword => 'ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್ ಮತ್ತೆ ನಮೂದಿಸಿ';

  @override
  String get authSendResetLink => 'ಮರುಹೊಂದಿಸುವ ಲಿಂಕ್ ಕಳುಹಿಸಿ';

  @override
  String get authBackToSignIn => 'ಸೈನ್ ಇನ್‌ಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String get authFullName => 'ಪೂರ್ಣ ಹೆಸರು';

  @override
  String authCreateRoleAccount(String role) {
    return '$role ಖಾತೆ ರಚಿಸಿ';
  }

  @override
  String get authDiscoverRole =>
      'ಸ್ಥಳೀಯ ಅಂಗಡಿಗಳು, ಉತ್ಪನ್ನಗಳು ಮತ್ತು ಆಫರ್‌ಗಳನ್ನು ನೋಡಿ';

  @override
  String get authManageRole =>
      'ನಿಮ್ಮ ಅಂಗಡಿ, ಉತ್ಪನ್ನಗಳು ಮತ್ತು ವಿಶ್ಲೇಷಣೆ ನಿರ್ವಹಿಸಿ';

  @override
  String get mapShopsNearby => 'ಹತ್ತಿರದ ಅಂಗಡಿಗಳು';

  @override
  String get mapShopsNearYou => 'ನಿಮ್ಮ ಹತ್ತಿರದ ಅಂಗಡಿಗಳು';

  @override
  String get mapSearchAddress => 'ವಿಳಾಸ ಅಥವಾ ಪ್ರದೇಶ ಹುಡುಕಿ...';

  @override
  String get mapCenterOnMe => 'ನನ್ನ ಸ್ಥಳಕ್ಕೆ ಕೇಂದ್ರೀಕರಿಸಿ';

  @override
  String get mapShowAll => 'ಎಲ್ಲಾ ಅಂಗಡಿಗಳ ಸ್ಥಳಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get mapNoLocation => 'ಹೊಂದುವ ಸ್ಥಳ ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String mapSearchFailed(String error) {
    return 'ಹುಡುಕಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get mapOpenMaps => 'ನಕ್ಷೆಗಳಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get mapViewDetails => 'ವಿವರಗಳನ್ನು ನೋಡಿ';

  @override
  String get mapCall => 'ಕರೆ ಮಾಡಿ';

  @override
  String get mapEnquire => 'ವಿಚಾರಿಸಿ';

  @override
  String get mapClose => 'ಮುಚ್ಚಿ';

  @override
  String get mapAddressMissing => 'ವಿಳಾಸ ನೀಡಿಲ್ಲ';

  @override
  String get mapDistanceUnknown => 'ದೂರ ತಿಳಿದಿಲ್ಲ';

  @override
  String get mapHoursUnknown => 'ಸಮಯದ ಮಾಹಿತಿ ಇಲ್ಲ';

  @override
  String get mapMissingCoordinates =>
      'ಈ ಅಂಗಡಿಗಳ ನಕ್ಷೆಯ ಸ್ಥಳ ಇನ್ನೂ ಉಳಿಸಿಲ್ಲ. ಮಾರಾಟಗಾರರಿಗೆ ಅಂಗಡಿಯ ಸ್ಥಳ ಉಳಿಸಲು ತಿಳಿಸಿ.';

  @override
  String get mapNoListings =>
      'ಈಗ ಯಾವುದೇ ಸಕ್ರಿಯ ಅಂಗಡಿಗಳಿಲ್ಲ. ಕಾಣಿಸಿಕೊಳ್ಳಲು ಮಾರಾಟಗಾರರು ಅಂಗಡಿ ಪ್ರೊಫೈಲ್ ಉಳಿಸಬೇಕು.';

  @override
  String get mapNoMatches => 'ಈ ಹುಡುಕಾಟ ಅಥವಾ ವರ್ಗಕ್ಕೆ ಅಂಗಡಿಗಳಿಲ್ಲ.';

  @override
  String get mapSomeMissingLocations =>
      'ಕೆಲವು ಅಂಗಡಿಗಳು ಇಲ್ಲಿ ಕಾಣಲು ನಕ್ಷೆಯ ಸ್ಥಳವನ್ನು ಉಳಿಸಬೇಕು.';

  @override
  String get mapLocationPrompt =>
      'ಡೀಫಾಲ್ಟ್ ಪ್ರದೇಶ ತೋರಿಸಲಾಗುತ್ತಿದೆ. ನಿಮ್ಮ ಸ್ಥಳಕ್ಕೆ ನಕ್ಷೆ ಕೇಂದ್ರೀಕರಿಸಲು ಸ್ಥಳ ಅನುಮತಿಸಿ.';

  @override
  String get mapLoadingNotice =>
      'ನಕ್ಷೆ ಇನ್ನೂ ಲೋಡ್ ಆಗುತ್ತಿದೆ. ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get mapRefresh => 'ಅಂಗಡಿಗಳ ಸ್ಥಳಗಳನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ';

  @override
  String mapLoadFailure(String error) {
    return 'ಅಂಗಡಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get listTab => 'ಪಟ್ಟಿ';

  @override
  String get listSearching => 'ಹುಡುಕಲಾಗುತ್ತಿದೆ...';

  @override
  String get listTryDifferent => 'ಬೇರೆ ಹುಡುಕಾಟ ಪದವನ್ನು ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get offerActive => 'ಸಕ್ರಿಯ ಆಫರ್‌ಗಳು';

  @override
  String get offerLoadFailed => 'ಆಫರ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get offerTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get offerNoneActive => 'ಈಗ ಸಕ್ರಿಯ ಆಫರ್‌ಗಳಿಲ್ಲ';

  @override
  String get offerCheckBack => 'ಸ್ಥಳೀಯ ಅಂಗಡಿಗಳ ಆಫರ್‌ಗಳಿಗಾಗಿ ನಂತರ ಮತ್ತೆ ನೋಡಿ.';

  @override
  String get listSearchShops => 'ಅಂಗಡಿಗಳನ್ನು ಹುಡುಕಿ';

  @override
  String get listSearchPlaceholder =>
      'ಅಂಗಡಿಗಳು, ಉತ್ಪನ್ನಗಳು ಅಥವಾ ವರ್ಗಗಳನ್ನು ಹುಡುಕಿ...';

  @override
  String get listShops => 'ಅಂಗಡಿಗಳು';

  @override
  String get listProducts => 'ಉತ್ಪನ್ನಗಳು';

  @override
  String get listNearby => 'ಹತ್ತಿರದಲ್ಲಿ';

  @override
  String get shopName => 'ಅಂಗಡಿಯ ಹೆಸರು';

  @override
  String get shopCategory => 'ವರ್ಗ';

  @override
  String get shopAddress => 'ವಿಳಾಸ';

  @override
  String get shopContact => 'ಸಂಪರ್ಕ';

  @override
  String get shopDescription => 'ವಿವರಣೆ';

  @override
  String get shopOpenInMaps => 'ನಕ್ಷೆಗಳಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get shopEnquire => 'ವಿಚಾರಿಸಿ';

  @override
  String get shopEdit => 'ಅಂಗಡಿ ಸಂಪಾದಿಸಿ';

  @override
  String get shopCreate => 'ಅಂಗಡಿ ರಚಿಸಿ';

  @override
  String get shopLooksGood => 'ಚೆನ್ನಾಗಿದೆ';

  @override
  String get shopNoResults => 'ಅಂಗಡಿಗಳು ಕಂಡುಬಂದಿಲ್ಲ';

  @override
  String get productName => 'ಉತ್ಪನ್ನದ ಹೆಸರು';

  @override
  String get productPrice => 'ಬೆಲೆ';

  @override
  String get productDescription => 'ವಿವರಣೆ';

  @override
  String get productAddImage => 'ಉತ್ಪನ್ನದ ಚಿತ್ರ ಸೇರಿಸಿ';

  @override
  String get productImageSelected =>
      'ಚಿತ್ರ ಆಯ್ಕೆಮಾಡಲಾಗಿದೆ. ಅಪ್‌ಲೋಡ್ ಮಾಡಲು ಉಳಿಸಿ ಒತ್ತಿ.';

  @override
  String get productEnquire => 'ಈ ಉತ್ಪನ್ನದ ಬಗ್ಗೆ ವಿಚಾರಿಸಿ';

  @override
  String get productEdit => 'ಉತ್ಪನ್ನ ಸಂಪಾದಿಸಿ';

  @override
  String get productDelete => 'ಉತ್ಪನ್ನ ಅಳಿಸಿ';

  @override
  String get productDeleted => 'ಉತ್ಪನ್ನ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get productSave => 'ಉಳಿಸಿ';

  @override
  String get offerTitle => 'ಆಫರ್ ಶೀರ್ಷಿಕೆ';

  @override
  String get offerAdd => 'ಆಫರ್ ಸೇರಿಸಿ';

  @override
  String get offerDelete => 'ಅಳಿಸಿ';

  @override
  String get offerDeleted => 'ಆಫರ್ ಅಳಿಸಲಾಗಿದೆ';

  @override
  String get offerValidUntil => 'ಅವಧಿ ಮುಗಿಯುವ ದಿನಾಂಕ';

  @override
  String get enquiryNew => 'ಹೊಸದು';

  @override
  String get enquirySend => 'ವಿಚಾರಣೆ ಕಳುಹಿಸಿ';

  @override
  String get enquiryCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get enquiryHint => 'ಸ್ಟಾಕ್, ಬೆಲೆ ಅಥವಾ ಸಮಯದ ಬಗ್ಗೆ ಕೇಳಿ';

  @override
  String enquirySent(String shopName) {
    return '$shopName ಅವರಿಗೆ ವಿಚಾರಣೆ ಕಳುಹಿಸಲಾಗಿದೆ.';
  }

  @override
  String get shopGeneric => 'ಅಂಗಡಿ';

  @override
  String enquiryFailed(String error) {
    return 'ವಿಚಾರಣೆ ಕಳುಹಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get enquiryReplySent => 'ಉತ್ತರ ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String get enquiryMessageSent => 'ಸಂದೇಶ ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String get enquiryPleaseSignIn => 'ವಿಚಾರಣೆಗಳನ್ನು ನೋಡಲು ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String enquiryAtShop(String shopName) {
    return '$shopName ಕುರಿತು ವಿಚಾರಿಸಿ';
  }

  @override
  String enquiryAboutProduct(String productName) {
    return 'ಇದರ ಬಗ್ಗೆ: $productName';
  }

  @override
  String get enquiryGeneral => 'ಸಾಮಾನ್ಯ ವಿಚಾರಣೆ';

  @override
  String get enquiriesMyTitle => 'ನನ್ನ ವಿಚಾರಣೆಗಳು';

  @override
  String get enquiriesPleaseSignIn =>
      'ನಿಮ್ಮ ವಿಚಾರಣೆಗಳನ್ನು ನೋಡಲು ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get enquiriesCouldNotLoad => 'ವಿಚಾರಣೆಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ';

  @override
  String get enquiriesTryAgain => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get enquiriesNew => 'ಹೊಸದು';

  @override
  String get enquiriesYourConversations => 'ನಿಮ್ಮ ಸಂಭಾಷಣೆಗಳು';

  @override
  String get enquiriesCustomerEmptySubtitle =>
      'ಉತ್ಪನ್ನ, ಬೆಲೆ ಅಥವಾ ಲಭ್ಯತೆಯ ಬಗ್ಗೆ ಸ್ಥಳೀಯ ಅಂಗಡಿಯನ್ನು ಕೇಳಿ.';

  @override
  String enquiriesCustomerCount(String count) {
    return 'ಸ್ಥಳೀಯ ಅಂಗಡಿಗಳೊಂದಿಗೆ $count ಸಂಭಾಷಣೆಗಳು';
  }

  @override
  String get enquiriesNoneYet => 'ಇನ್ನೂ ವಿಚಾರಣೆಗಳಿಲ್ಲ';

  @override
  String get enquiriesStartConversation =>
      'ಅಂಗಡಿಯೊಂದಿಗೆ ಸಂಭಾಷಣೆ ಆರಂಭಿಸಿ. ನಿಮ್ಮ ಸಂದೇಶಗಳು ಮತ್ತು ಉತ್ತರಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get enquiriesFindShop => 'ಅಂಗಡಿ ಹುಡುಕಿ';

  @override
  String get enquiriesNothingFiltered => 'ಈ ಫಿಲ್ಟರ್‌ನಲ್ಲಿ ಏನೂ ಇಲ್ಲ';

  @override
  String get enquiriesChooseFilter =>
      'ನಿಮ್ಮ ಸಂಭಾಷಣೆಗಳನ್ನು ನೋಡಲು ಬೇರೆ ಫಿಲ್ಟರ್ ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get enquiriesAll => 'ಎಲ್ಲಾ';

  @override
  String get enquiriesWaiting => 'ಕಾಯುತ್ತಿದೆ';

  @override
  String get enquiriesNeedsReply => 'ಉತ್ತರ ಬೇಕಿದೆ';

  @override
  String get enquiriesReplied => 'ಉತ್ತರಿಸಲಾಗಿದೆ';

  @override
  String get enquiriesVendorTitle => 'ವಿಚಾರಣೆಗಳು';

  @override
  String get enquiriesCustomerConversations => 'ಗ್ರಾಹಕರ ಸಂಭಾಷಣೆಗಳು';

  @override
  String get enquiriesVendorEmptySubtitle =>
      'ನಿಮ್ಮ ಅಂಗಡಿ ಮತ್ತು ಉತ್ಪನ್ನಗಳ ಬಗ್ಗೆ ಗ್ರಾಹಕರ ಪ್ರಶ್ನೆಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String enquiriesWaitingForReply(String count) {
    return 'ನಿಮ್ಮ ಉತ್ತರಕ್ಕಾಗಿ $count ಕಾಯುತ್ತಿವೆ';
  }

  @override
  String get enquiriesNoCustomerYet => 'ಇನ್ನೂ ಗ್ರಾಹಕರ ವಿಚಾರಣೆಗಳಿಲ್ಲ';

  @override
  String get enquiriesCustomerStart =>
      'ಗ್ರಾಹಕರು ನಿಮ್ಮ ಅಂಗಡಿಯನ್ನು ಸಂಪರ್ಕಿಸಿದಾಗ ಸಂಭಾಷಣೆ ಇಲ್ಲಿ ಕಾಣುತ್ತದೆ.';

  @override
  String get enquiriesNoConversationsFiltered =>
      'ಈ ಫಿಲ್ಟರ್‌ನಲ್ಲಿ ಸಂಭಾಷಣೆಗಳಿಲ್ಲ';

  @override
  String get enquiriesChooseCustomerFilter =>
      'ಗ್ರಾಹಕರ ಸಂದೇಶಗಳನ್ನು ನೋಡಲು ಬೇರೆ ಫಿಲ್ಟರ್ ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get threadReplySent => 'ಉತ್ತರ ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String get threadMessageSent => 'ಸಂದೇಶ ಕಳುಹಿಸಲಾಗಿದೆ';

  @override
  String threadSendFailed(String error) {
    return 'ಸಂದೇಶ ಕಳುಹಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get threadTitleFallback => 'ವಿಚಾರಣೆ';

  @override
  String get threadReplied => 'ಉತ್ತರಿಸಲಾಗಿದೆ';

  @override
  String get threadOpen => 'ತೆರೆದಿದೆ';

  @override
  String get threadLoadFailed => 'ಉತ್ತರಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ದೋಷ';

  @override
  String get threadReplyHint => 'ಗ್ರಾಹಕರಿಗೆ ಉತ್ತರಿಸಿ...';

  @override
  String get threadMessageHint => 'ಅಂಗಡಿಗೆ ಸಂದೇಶ ಕಳುಹಿಸಿ...';

  @override
  String get threadCustomer => 'ಗ್ರಾಹಕ';

  @override
  String get threadYou => 'ನೀವು';

  @override
  String get threadShopOwner => 'ಅಂಗಡಿ ಮಾಲೀಕರು';

  @override
  String threadAboutProduct(String productName) {
    return 'ಇದರ ಬಗ್ಗೆ: $productName';
  }

  @override
  String get vendorDashboard => 'ಡ್ಯಾಶ್‌ಬೋರ್ಡ್';

  @override
  String get vendorProducts => 'ಉತ್ಪನ್ನಗಳು';

  @override
  String get vendorOffers => 'ಆಫರ್‌ಗಳು';

  @override
  String get vendorHelp => 'ಸಹಾಯ';

  @override
  String get vendorEditShop => 'ಅಂಗಡಿ ಸಂಪಾದಿಸಿ';

  @override
  String get vendorYourShop => 'ನಿಮ್ಮ ಅಂಗಡಿ';

  @override
  String vendorWelcome(String name) {
    return 'ಸ್ವಾಗತ, $name';
  }

  @override
  String get vendorManageDescription =>
      'ನಿಮ್ಮ ಅಂಗಡಿ, ಉತ್ಪನ್ನಗಳು, ಆಫರ್‌ಗಳು ಮತ್ತು ಗ್ರಾಹಕರ ವಿಚಾರಣೆಗಳನ್ನು ನಿರ್ವಹಿಸಿ.';

  @override
  String get vendorShopSummary => 'ಅಂಗಡಿಯ ಸಾರಾಂಶ';

  @override
  String get vendorNoProfile => 'ಇನ್ನೂ ಅಂಗಡಿ ಪ್ರೊಫೈಲ್ ಇಲ್ಲ';

  @override
  String get vendorSetupStorefront =>
      'ಉತ್ಪನ್ನಗಳನ್ನು ಪಟ್ಟಿ ಮಾಡಲು ಅಂಗಡಿಯ ವಿವರಗಳನ್ನು ಸಿದ್ಧಪಡಿಸಿ.';

  @override
  String get vendorCreateShop => 'ನಿಮ್ಮ ಅಂಗಡಿ ರಚಿಸಿ';

  @override
  String get vendorLoadingShop => 'ಅಂಗಡಿ ಲೋಡ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get vendorNoShop => 'ಇನ್ನೂ ಅಂಗಡಿ ಇಲ್ಲ';

  @override
  String get vendorCreateShopFirst =>
      'ಉತ್ಪನ್ನಗಳನ್ನು ಸೇರಿಸಲು ಮೊದಲು ಅಂಗಡಿ ರಚಿಸಿ.';

  @override
  String get vendorCreateShopFirstOffers =>
      'ಆಫರ್‌ಗಳನ್ನು ಸೇರಿಸಲು ಮೊದಲು ಅಂಗಡಿ ರಚಿಸಿ.';

  @override
  String productDeletePrompt(String name) {
    return '$name ಅಳಿಸಲು ಖಚಿತವೇ?';
  }

  @override
  String productDeleteFailed(String error) {
    return 'ಉತ್ಪನ್ನ ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String productAvailableNow(String name) {
    return '$name ಈಗ ಲಭ್ಯವಿದೆ';
  }

  @override
  String productUnavailableNow(String name) {
    return '$name ಈಗ ಲಭ್ಯವಿಲ್ಲ';
  }

  @override
  String productAvailabilityFailed(String error) {
    return 'ಲಭ್ಯತೆಯನ್ನು ನವೀಕರಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String offerDeletePrompt(String title) {
    return '$title ಅಳಿಸಲು ಖಚಿತವೇ?';
  }

  @override
  String offerDeleteFailed(String error) {
    return 'ಆಫರ್ ಅಳಿಸಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get offerErrorLoading => 'ಆಫರ್‌ಗಳನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ';

  @override
  String get offerNoItems => 'ಇನ್ನೂ ಆಫರ್‌ಗಳಿಲ್ಲ';

  @override
  String get offerAttractCustomers =>
      'ಗ್ರಾಹಕರನ್ನು ಆಕರ್ಷಿಸಲು ನಿಮ್ಮ ಮೊದಲ ಆಫರ್ ಸೇರಿಸಿ.';

  @override
  String get productErrorLoading => 'ಉತ್ಪನ್ನಗಳನ್ನು ಲೋಡ್ ಮಾಡುವಲ್ಲಿ ದೋಷ';

  @override
  String get productNoItems => 'ಇನ್ನೂ ಉತ್ಪನ್ನಗಳಿಲ್ಲ';

  @override
  String get productStartSelling => 'ಮಾರಾಟ ಆರಂಭಿಸಲು ನಿಮ್ಮ ಮೊದಲ ಉತ್ಪನ್ನ ಸೇರಿಸಿ.';

  @override
  String get commonRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get vendorAddProduct => 'ಉತ್ಪನ್ನ ಸೇರಿಸಿ';

  @override
  String get vendorDelete => 'ಅಳಿಸಿ';

  @override
  String get vendorCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get analyticsRefreshShort => 'ರಿಫ್ರೆಶ್';

  @override
  String get analyticsTitle => 'ವಿಶ್ಲೇಷಣೆ';

  @override
  String get profileSignOutPrompt => 'ಸೈನ್ ಔಟ್ ಮಾಡಬೇಕೇ?';

  @override
  String get profileSignOut => 'ಸೈನ್ ಔಟ್';

  @override
  String get profileLanguage => 'ಭಾಷೆ';

  @override
  String get profileConfirmSignOut =>
      'ನಿಮ್ಮ ಖಾತೆಯನ್ನು ಬಳಸಲು ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಬಹುದು.';

  @override
  String get profileYourProfile => 'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್';

  @override
  String get profileAccountPreferences =>
      'ನಿಮ್ಮ ಖಾತೆಯ ವಿವರಗಳು ಮತ್ತು ಆದ್ಯತೆಗಳು.';

  @override
  String get profileContactDetails => 'ಸಂಪರ್ಕ ವಿವರಗಳು';

  @override
  String get profileInformationLinked => 'ನಿಮ್ಮ ಖಾತೆಗೆ ಜೋಡಿಸಿದ ಮಾಹಿತಿ.';

  @override
  String get profileEmailAddress => 'ಇಮೇಲ್ ವಿಳಾಸ';

  @override
  String get profilePhoneNumber => 'ದೂರವಾಣಿ ಸಂಖ್ಯೆ';

  @override
  String get profileNotProvided => 'ನೀಡಿಲ್ಲ';

  @override
  String get profileAccountType => 'ಖಾತೆಯ ಪ್ರಕಾರ';

  @override
  String get profileSession => 'ಸೆಷನ್';

  @override
  String get profileSignOutDevice => 'ಈ ಸಾಧನದಲ್ಲಿ Shopspot ನಿಂದ ಸೈನ್ ಔಟ್ ಮಾಡಿ.';

  @override
  String get profileEmailMissing => 'ಇಮೇಲ್ ನೀಡಿಲ್ಲ';

  @override
  String profileMemberSince(String date) {
    return 'ಸದಸ್ಯರಾದ ದಿನಾಂಕ: $date';
  }

  @override
  String get profileVendorDescription =>
      'ನಿಮ್ಮ ಅಂಗಡಿ ನಿರ್ವಹಿಸಿ ಮತ್ತು ಗ್ರಾಹಕರೊಂದಿಗೆ ಸಂಪರ್ಕ ಸಾಧಿಸಿ.';

  @override
  String get profileCustomerDescription =>
      'ಸ್ಥಳೀಯ ಅಂಗಡಿಗಳನ್ನು ನೋಡಿ ಮತ್ತು ನಿಮ್ಮ ವಿಚಾರಣೆಗಳನ್ನು ಒಂದೇ ಸ್ಥಳದಲ್ಲಿ ಇರಿಸಿ.';

  @override
  String get profileDefaultName => 'Shopspot ಬಳಕೆದಾರ';

  @override
  String profileAccountLabel(String role) {
    return '$role ಖಾತೆ';
  }

  @override
  String get supportTitle => 'ಜೋ';

  @override
  String get supportContactTeam => 'ತಂಡವನ್ನು ಸಂಪರ್ಕಿಸಿ';

  @override
  String get supportContinue => 'ಮುಂದುವರಿಸಿ';

  @override
  String get supportNewChat => 'ಹೊಸ ಚಾಟ್';

  @override
  String get supportEndChat => 'ಚಾಟ್ ಮುಗಿಸಿ';

  @override
  String get supportEndDeletePrompt => 'ಈ ಚಾಟ್ ಮುಗಿಸಿ ಅಳಿಸಬೇಕೇ?';

  @override
  String get supportSendMessage => 'ಸಂದೇಶ ಕಳುಹಿಸಿ';

  @override
  String get supportVoiceStart => 'ಮಾತನಾಡಿ ಬರೆಯಿರಿ';

  @override
  String get supportVoiceStop => 'ಧ್ವನಿ ಕೇಳುವುದನ್ನು ನಿಲ್ಲಿಸಿ';

  @override
  String get supportVoiceListening =>
      'ಕೇಳಲಾಗುತ್ತಿದೆ… ನಿಮ್ಮ ಪ್ರಶ್ನೆಯನ್ನು ಮಾತನಾಡಿ';

  @override
  String get supportVoicePreparing => 'ಧ್ವನಿ ಗುರುತಿಸುವಿಕೆ ಸಿದ್ಧವಾಗುತ್ತಿದೆ…';

  @override
  String get supportVoiceUnavailable =>
      'ಧ್ವನಿ ಇನ್‌ಪುಟ್ ಲಭ್ಯವಿಲ್ಲ. ಮೈಕ್ರೋಫೋನ್ ಮತ್ತು ಮಾತು ಗುರುತಿಸುವ ಅನುಮತಿಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get supportVoiceLocaleUnavailable =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಈ ಭಾಷೆಯ ಧ್ವನಿ ಇನ್‌ಪುಟ್ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get supportVoiceReply => 'ಉತ್ತರವನ್ನು ಕೇಳಿ';

  @override
  String get supportVoicePlaybackUnavailable =>
      'ಈ ಸಾಧನದಲ್ಲಿ ಧ್ವನಿ ಉತ್ತರಗಳು ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get supportPromptGeneral => 'ನಾನು ನಿಮಗೆ ಏನು ಸಹಾಯ ಮಾಡಲಿ?';

  @override
  String get supportPromptProduct => 'ಉತ್ಪನ್ನ ಹುಡುಕಲು ಸಹಾಯ ಮಾಡಿ';

  @override
  String get supportPromptShop => 'ನನ್ನ ಅಂಗಡಿಯನ್ನು ಹೇಗೆ ನಿರ್ವಹಿಸಲಿ?';

  @override
  String get assistantAskHint => 'ಅಂಗಡಿಗಳು, ಉತ್ಪನ್ನಗಳು, ಆಫರ್‌ಗಳ ಬಗ್ಗೆ ಕೇಳಿ...';

  @override
  String get supportIdleTitle =>
      'ಇನ್ನೂ ಇದ್ದೀರಾ? ಈ ಚಾಟ್‌ಗೆ ಏನು ಮಾಡಬೇಕೆಂದು ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get supportIdleExpiry =>
      '30 ದಿನಗಳವರೆಗೆ ನಿಷ್ಕ್ರಿಯವಾಗಿರುವ ಚಾಟ್‌ಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String supportLoadFailure(String error) {
    return 'ಸಂಭಾಷಣೆಯನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String supportEndFailure(String error) {
    return 'ಚಾಟ್ ಮುಗಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String supportStartFailure(String error) {
    return 'ಹೊಸ ಚಾಟ್ ಪ್ರಾರಂಭಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ: $error';
  }

  @override
  String get supportEndDeleteContent =>
      'ಈ ಸಂಭಾಷಣೆ ಮತ್ತು ಅದರ ಸಂದೇಶಗಳನ್ನು ಈಗ ಅಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get assistantWelcome =>
      'ನಮಸ್ಕಾರ. LocalBiz ಬಳಸುವ ವಿಧಾನ ಅಥವಾ ನಿಮ್ಮ ಹತ್ತಿರದ ಅಂಗಡಿಗಳು ಮತ್ತು ಉತ್ಪನ್ನಗಳ ಬಗ್ಗೆ ಕೇಳಿ. ನಾನು ಆ್ಯಪ್‌ನ ಡೇಟಾದಿಂದ ಮಾತ್ರ ಉತ್ತರಿಸುತ್ತೇನೆ.';

  @override
  String get assistantFooter => 'ಉತ್ತರಗಳು ಆ್ಯಪ್‌ನ ಡೇಟಾದಿಂದ ಮಾತ್ರ ಬರುತ್ತವೆ.';

  @override
  String get assistantLimit =>
      'ಇಂದಿನ ಮಿತಿಯನ್ನು ತಲುಪಿದ್ದೀರಿ. ನಾಳೆ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get assistantUnavailable => 'ಸಹಾಯ ಸಹಾಯಕ ಈಗ ಲಭ್ಯವಿಲ್ಲ.';

  @override
  String get assistantTimeout =>
      'ಸಹಾಯ ಸಹಾಯಕಕ್ಕೆ ಹೆಚ್ಚು ಸಮಯ ಬೇಕಾಯಿತು. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get assistantSignIn => 'ದಯವಿಟ್ಟು ಮತ್ತೆ ಸೈನ್ ಇನ್ ಮಾಡಿ.';

  @override
  String get commonSave => 'ಉಳಿಸಿ';

  @override
  String get commonCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get commonDelete => 'ಅಳಿಸಿ';

  @override
  String get commonSearch => 'ಹುಡುಕಿ';

  @override
  String get commonLoading => 'ಲೋಡ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get commonUnknownShop => 'ತಿಳಿಯದ ಅಂಗಡಿ';

  @override
  String get commonBack => 'ಹಿಂದೆ';

  @override
  String get commonOpen => 'ತೆರೆದಿದೆ';

  @override
  String get commonClosed => 'ಮುಚ್ಚಿದೆ';

  @override
  String get shopOpenMapsButton => 'ನಕ್ಷೆಗಳಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get productInStock => 'ಸ್ಟಾಕ್‌ನಲ್ಲಿದೆ';

  @override
  String get productOutOfStock => 'ಸ್ಟಾಕ್‌ನಲ್ಲಿಲ್ಲ';

  @override
  String get commonDescription => 'ವಿವರಣೆ';

  @override
  String get shopDetails => 'ಅಂಗಡಿಯ ವಿವರಗಳು';

  @override
  String commonContactNumber(String number) {
    return 'ಸಂಪರ್ಕ: $number';
  }

  @override
  String get productEnquireButton => 'ಈ ಉತ್ಪನ್ನದ ಬಗ್ಗೆ ವಿಚಾರಿಸಿ';

  @override
  String errorSearch(String error) {
    return 'ಹುಡುಕಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String errorLoadShops(String error) {
    return 'ಅಂಗಡಿಗಳನ್ನು ಲೋಡ್ ಮಾಡಲು ವಿಫಲವಾಗಿದೆ: $error';
  }

  @override
  String get errorNetwork => 'ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಪರಿಶೀಲಿಸಿ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get languageNameEn => 'English';

  @override
  String get languageNameKn => 'ಕನ್ನಡ';

  @override
  String get languageNameHi => 'हिन्दी';

  @override
  String get languageButtonTooltip => 'ಭಾಷೆ ಬದಲಾಯಿಸಿ';

  @override
  String get themeLight => 'ಬೆಳಕು';

  @override
  String get themeDark => 'ಕತ್ತಲೆ';
}
