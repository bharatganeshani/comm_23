// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navEnquiries => 'Enquiries';

  @override
  String get navAnalytics => 'Analytics';

  @override
  String get navProfile => 'Profile';

  @override
  String get navMap => 'Map';

  @override
  String get navCatalogue => 'Catalogue';

  @override
  String get navHelp => 'Help';

  @override
  String get authLogin => 'Log in';

  @override
  String get authRegister => 'Register';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authConfirmPassword => 'Confirm password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authSignOut => 'Sign out';

  @override
  String get authCreateAccount => 'Create account';

  @override
  String get authChooseRole => 'Choose your role';

  @override
  String get authCustomer => 'Customer';

  @override
  String get authVendor => 'Vendor';

  @override
  String get authName => 'Name';

  @override
  String get authPhone => 'Phone number';

  @override
  String get authWelcomeBack => 'Welcome back';

  @override
  String get authLoginSubtitle =>
      'Sign in to continue to Shopspot marketplace.';

  @override
  String get authRegisterSubtitle =>
      'Join Shopspot as a customer or local vendor.';

  @override
  String get authCreateYourAccount => 'Create your account';

  @override
  String get authDontHaveAccount => 'Don\'t have an account? ';

  @override
  String get authVerifyEmail => 'Verify your email';

  @override
  String authVerifyEmailBody(String email) {
    return 'We sent a verification link to $email. Please verify your email and then sign in.';
  }

  @override
  String get authOk => 'OK';

  @override
  String get authResetLinkSent => 'Reset link sent';

  @override
  String authResetInstructions(String email) {
    return 'Check $email for instructions to reset your password.';
  }

  @override
  String get authResetPassword => 'Reset password';

  @override
  String get authResetSubtitle =>
      'Enter your account email and we will send a reset link.';

  @override
  String get authEmailExample => 'you@example.com';

  @override
  String get authEnterPassword => 'Enter your password';

  @override
  String get authFullNameExample => 'Alex Johnson';

  @override
  String get authPhoneExample => '+91 98765 43210';

  @override
  String get authAtLeast6 => 'At least 6 characters';

  @override
  String get authReenterPassword => 'Re-enter your password';

  @override
  String get authSendResetLink => 'Send reset link';

  @override
  String get authBackToSignIn => 'Back to Sign in';

  @override
  String get authFullName => 'Full name';

  @override
  String authCreateRoleAccount(String role) {
    return 'Create $role Account';
  }

  @override
  String get authDiscoverRole => 'Discover local shops, products and offers';

  @override
  String get authManageRole => 'Manage your shop, products and analytics';

  @override
  String get mapShopsNearby => 'Shops Nearby';

  @override
  String get mapShopsNearYou => 'Shops near you';

  @override
  String get mapSearchAddress => 'Search by address or area...';

  @override
  String get mapCenterOnMe => 'Center on me';

  @override
  String get mapShowAll => 'Show all shop locations';

  @override
  String get mapNoLocation => 'No matching location was found.';

  @override
  String mapSearchFailed(String error) {
    return 'Failed to search: $error';
  }

  @override
  String get mapOpenMaps => 'Open in Maps';

  @override
  String get mapViewDetails => 'View Details';

  @override
  String get mapCall => 'Call';

  @override
  String get mapEnquire => 'Enquire';

  @override
  String get mapClose => 'Close';

  @override
  String get mapAddressMissing => 'Address not provided';

  @override
  String get mapDistanceUnknown => 'Distance unknown';

  @override
  String get mapHoursUnknown => 'Hours not available';

  @override
  String get mapMissingCoordinates =>
      'These shop listings do not have map coordinates yet. Ask the vendors to save their shop location.';

  @override
  String get mapNoListings =>
      'No active shop listings yet. Vendor accounts need a saved shop profile to appear here.';

  @override
  String get mapNoMatches => 'No shops match this search or category.';

  @override
  String get mapSomeMissingLocations =>
      'Some shops need a saved map location before they can appear here.';

  @override
  String get mapLocationPrompt =>
      'Showing the default area. Allow location to centre the map on you.';

  @override
  String get mapLoadingNotice =>
      'The map is still loading. Check your internet connection.';

  @override
  String get mapRefresh => 'Refresh shop locations';

  @override
  String mapLoadFailure(String error) {
    return 'Failed to load shops: $error';
  }

  @override
  String get listTab => 'List';

  @override
  String get listSearching => 'Searching...';

  @override
  String get listTryDifferent => 'Try a different search term.';

  @override
  String get offerActive => 'Active offers';

  @override
  String get offerLoadFailed => 'Could not load offers';

  @override
  String get offerTryAgain => 'Try again';

  @override
  String get offerNoneActive => 'No active offers right now';

  @override
  String get offerCheckBack => 'Check back later for offers from local shops.';

  @override
  String get listSearchShops => 'Search shops';

  @override
  String get listSearchPlaceholder =>
      'Search shops, products, or categories...';

  @override
  String get listShops => 'Shops';

  @override
  String get listProducts => 'Products';

  @override
  String get listNearby => 'Nearby';

  @override
  String get shopName => 'Shop name';

  @override
  String get shopCategory => 'Category';

  @override
  String get shopAddress => 'Address';

  @override
  String get shopContact => 'Contact';

  @override
  String get shopDescription => 'Description';

  @override
  String get shopOpenInMaps => 'Open in Maps';

  @override
  String get shopEnquire => 'Enquire';

  @override
  String get shopEdit => 'Edit shop';

  @override
  String get shopCreate => 'Create shop';

  @override
  String get shopLooksGood => 'Looks good';

  @override
  String get shopNoResults => 'No shops found';

  @override
  String get productName => 'Product name';

  @override
  String get productPrice => 'Price';

  @override
  String get productDescription => 'Description';

  @override
  String get productAddImage => 'Add Product Image';

  @override
  String get productImageSelected => 'Image selected. Tap Save to upload.';

  @override
  String get productEnquire => 'Enquire about this product';

  @override
  String get productEdit => 'Edit product';

  @override
  String get productDelete => 'Delete product';

  @override
  String get productDeleted => 'Product deleted';

  @override
  String get productSave => 'Save';

  @override
  String get offerTitle => 'Offer title';

  @override
  String get offerAdd => 'Add offer';

  @override
  String get offerDelete => 'Delete';

  @override
  String get offerDeleted => 'Offer deleted';

  @override
  String get offerValidUntil => 'Valid until';

  @override
  String get enquiryNew => 'New';

  @override
  String get enquirySend => 'Send enquiry';

  @override
  String get enquiryCancel => 'Cancel';

  @override
  String get enquiryHint => 'Ask about stock, price or timing';

  @override
  String enquirySent(String shopName) {
    return 'Enquiry sent to $shopName.';
  }

  @override
  String get shopGeneric => 'the shop';

  @override
  String enquiryFailed(String error) {
    return 'Failed to send enquiry: $error';
  }

  @override
  String get enquiryReplySent => 'Reply sent';

  @override
  String get enquiryMessageSent => 'Message sent';

  @override
  String get enquiryPleaseSignIn => 'Please sign in to view enquiries.';

  @override
  String enquiryAtShop(String shopName) {
    return 'Enquire at $shopName';
  }

  @override
  String enquiryAboutProduct(String productName) {
    return 'About: $productName';
  }

  @override
  String get enquiryGeneral => 'General enquiry';

  @override
  String get vendorDashboard => 'Dashboard';

  @override
  String get vendorProducts => 'Products';

  @override
  String get vendorOffers => 'Offers';

  @override
  String get vendorHelp => 'Help';

  @override
  String get vendorEditShop => 'Edit shop';

  @override
  String get vendorYourShop => 'Your shop';

  @override
  String vendorWelcome(String name) {
    return 'Welcome, $name';
  }

  @override
  String get vendorManageDescription =>
      'Manage your shop, products, offers, and customer enquiries.';

  @override
  String get vendorShopSummary => 'Shop summary';

  @override
  String get vendorNoProfile => 'No shop profile yet';

  @override
  String get vendorSetupStorefront =>
      'Set up your storefront details to start listing products.';

  @override
  String get vendorCreateShop => 'Create your shop';

  @override
  String get vendorAddProduct => 'Add product';

  @override
  String get vendorDelete => 'Delete';

  @override
  String get vendorCancel => 'Cancel';

  @override
  String get analyticsRefresh => 'Refresh analytics';

  @override
  String get analyticsRefreshShort => 'Refresh';

  @override
  String get analyticsTitle => 'Analytics';

  @override
  String get profileSignOutPrompt => 'Sign out?';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileConfirmSignOut =>
      'You can sign back in to access your account again.';

  @override
  String get profileYourProfile => 'Your profile';

  @override
  String get profileAccountPreferences =>
      'Your account details and preferences.';

  @override
  String get profileContactDetails => 'Contact details';

  @override
  String get profileInformationLinked =>
      'The information linked to your account.';

  @override
  String get profileEmailAddress => 'Email address';

  @override
  String get profilePhoneNumber => 'Phone number';

  @override
  String get profileNotProvided => 'Not provided';

  @override
  String get profileAccountType => 'Account type';

  @override
  String get profileSession => 'Session';

  @override
  String get profileSignOutDevice => 'Sign out of Shopspot on this device.';

  @override
  String get profileEmailMissing => 'Email not provided';

  @override
  String profileMemberSince(String date) {
    return 'Member since $date';
  }

  @override
  String get profileVendorDescription =>
      'Manage your storefront and connect with customers.';

  @override
  String get profileCustomerDescription =>
      'Discover local shops and keep your enquiries in one place.';

  @override
  String get profileDefaultName => 'Shopspot User';

  @override
  String profileAccountLabel(String role) {
    return '$role account';
  }

  @override
  String get supportTitle => 'Joe';

  @override
  String get supportContactTeam => 'Contact the team';

  @override
  String get supportContinue => 'Continue';

  @override
  String get supportNewChat => 'New chat';

  @override
  String get supportEndChat => 'End chat';

  @override
  String get supportEndDeletePrompt => 'End and delete this chat?';

  @override
  String get supportSendMessage => 'Send message';

  @override
  String get supportPromptGeneral => 'What can you help me with?';

  @override
  String get supportPromptProduct => 'Help me find a product';

  @override
  String get supportPromptShop => 'How do I manage my shop?';

  @override
  String get assistantAskHint => 'Ask about shops, products, offers...';

  @override
  String get supportIdleTitle =>
      'Still there? Choose what to do with this chat.';

  @override
  String get supportIdleExpiry =>
      'Chats inactive for 30 days are deleted automatically.';

  @override
  String supportLoadFailure(String error) {
    return 'Failed to load conversation: $error';
  }

  @override
  String supportEndFailure(String error) {
    return 'Could not end chat: $error';
  }

  @override
  String supportStartFailure(String error) {
    return 'Could not start a new chat: $error';
  }

  @override
  String get supportEndDeleteContent =>
      'This conversation and its messages will be deleted now.';

  @override
  String get assistantWelcome =>
      'Hi. Ask me how to use LocalBiz, or about shops and products near you. I answer from the app\'s data only.';

  @override
  String get assistantFooter => 'Replies come from the app\'s data only.';

  @override
  String get assistantLimit =>
      'You have reached today\'s limit. Try again tomorrow.';

  @override
  String get assistantUnavailable =>
      'The help assistant is unavailable right now.';

  @override
  String get assistantTimeout => 'The help assistant took too long. Try again.';

  @override
  String get assistantSignIn => 'Please sign in again.';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonUnknownShop => 'Unknown shop';

  @override
  String errorSearch(String error) {
    return 'Search failed: $error';
  }

  @override
  String errorLoadShops(String error) {
    return 'Failed to load shops: $error';
  }

  @override
  String get errorNetwork => 'Check your internet connection and try again.';

  @override
  String get languageNameEn => 'English';

  @override
  String get languageNameKn => 'ಕನ್ನಡ';

  @override
  String get languageNameHi => 'हिन्दी';

  @override
  String get languageButtonTooltip => 'Change language';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';
}
