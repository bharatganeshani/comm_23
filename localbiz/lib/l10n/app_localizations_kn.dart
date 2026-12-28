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
  String get navHelp => 'ಸಹಾಯ';

  @override
  String get authLogin => 'ಲಾಗಿನ್';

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
  String get vendorAddProduct => 'ಉತ್ಪನ್ನ ಸೇರಿಸಿ';

  @override
  String get vendorDelete => 'ಅಳಿಸಿ';

  @override
  String get vendorCancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get analyticsRefresh => 'ವಿಶ್ಲೇಷಣೆ ರಿಫ್ರೆಶ್ ಮಾಡಿ';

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
