import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('kn'),
  ];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navEnquiries.
  ///
  /// In en, this message translates to:
  /// **'Enquiries'**
  String get navEnquiries;

  /// No description provided for @navAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get navAnalytics;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @navCatalogue.
  ///
  /// In en, this message translates to:
  /// **'Catalogue'**
  String get navCatalogue;

  /// No description provided for @navHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get navHelp;

  /// No description provided for @authLogin.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get authLogin;

  /// No description provided for @authRegister.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegister;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPassword;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignIn;

  /// No description provided for @authSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get authSignOut;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccount;

  /// No description provided for @authChooseRole.
  ///
  /// In en, this message translates to:
  /// **'Choose your role'**
  String get authChooseRole;

  /// No description provided for @authCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get authCustomer;

  /// No description provided for @authVendor.
  ///
  /// In en, this message translates to:
  /// **'Vendor'**
  String get authVendor;

  /// No description provided for @authName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get authName;

  /// No description provided for @authPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get authPhone;

  /// No description provided for @authWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcomeBack;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue to Shopspot marketplace.'**
  String get authLoginSubtitle;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join Shopspot as a customer or local vendor.'**
  String get authRegisterSubtitle;

  /// No description provided for @authCreateYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get authCreateYourAccount;

  /// No description provided for @authDontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get authDontHaveAccount;

  /// No description provided for @authVerifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get authVerifyEmail;

  /// No description provided for @authVerifyEmailBody.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification link to {email}. Please verify your email and then sign in.'**
  String authVerifyEmailBody(String email);

  /// No description provided for @authOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get authOk;

  /// No description provided for @authResetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Reset link sent'**
  String get authResetLinkSent;

  /// No description provided for @authResetInstructions.
  ///
  /// In en, this message translates to:
  /// **'Check {email} for instructions to reset your password.'**
  String authResetInstructions(String email);

  /// No description provided for @authResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get authResetPassword;

  /// No description provided for @authResetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email and we will send a reset link.'**
  String get authResetSubtitle;

  /// No description provided for @authEmailExample.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get authEmailExample;

  /// No description provided for @authEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get authEnterPassword;

  /// No description provided for @authFullNameExample.
  ///
  /// In en, this message translates to:
  /// **'Alex Johnson'**
  String get authFullNameExample;

  /// No description provided for @authPhoneExample.
  ///
  /// In en, this message translates to:
  /// **'+91 98765 43210'**
  String get authPhoneExample;

  /// No description provided for @authAtLeast6.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get authAtLeast6;

  /// No description provided for @authReenterPassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get authReenterPassword;

  /// No description provided for @authSendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get authSendResetLink;

  /// No description provided for @authBackToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign in'**
  String get authBackToSignIn;

  /// No description provided for @authFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get authFullName;

  /// No description provided for @authCreateRoleAccount.
  ///
  /// In en, this message translates to:
  /// **'Create {role} Account'**
  String authCreateRoleAccount(String role);

  /// No description provided for @authDiscoverRole.
  ///
  /// In en, this message translates to:
  /// **'Discover local shops, products and offers'**
  String get authDiscoverRole;

  /// No description provided for @authManageRole.
  ///
  /// In en, this message translates to:
  /// **'Manage your shop, products and analytics'**
  String get authManageRole;

  /// No description provided for @mapShopsNearby.
  ///
  /// In en, this message translates to:
  /// **'Shops Nearby'**
  String get mapShopsNearby;

  /// Reference translation; review with a native speaker.
  ///
  /// In en, this message translates to:
  /// **'Shops near you'**
  String get mapShopsNearYou;

  /// No description provided for @mapSearchAddress.
  ///
  /// In en, this message translates to:
  /// **'Search by address or area...'**
  String get mapSearchAddress;

  /// No description provided for @mapCenterOnMe.
  ///
  /// In en, this message translates to:
  /// **'Center on me'**
  String get mapCenterOnMe;

  /// No description provided for @mapShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all shop locations'**
  String get mapShowAll;

  /// No description provided for @mapNoLocation.
  ///
  /// In en, this message translates to:
  /// **'No matching location was found.'**
  String get mapNoLocation;

  /// No description provided for @mapSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to search: {error}'**
  String mapSearchFailed(String error);

  /// No description provided for @mapOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get mapOpenMaps;

  /// No description provided for @mapViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get mapViewDetails;

  /// No description provided for @mapCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get mapCall;

  /// No description provided for @mapEnquire.
  ///
  /// In en, this message translates to:
  /// **'Enquire'**
  String get mapEnquire;

  /// No description provided for @mapClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get mapClose;

  /// No description provided for @mapAddressMissing.
  ///
  /// In en, this message translates to:
  /// **'Address not provided'**
  String get mapAddressMissing;

  /// No description provided for @mapDistanceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Distance unknown'**
  String get mapDistanceUnknown;

  /// No description provided for @mapHoursUnknown.
  ///
  /// In en, this message translates to:
  /// **'Hours not available'**
  String get mapHoursUnknown;

  /// No description provided for @mapMissingCoordinates.
  ///
  /// In en, this message translates to:
  /// **'These shop listings do not have map coordinates yet. Ask the vendors to save their shop location.'**
  String get mapMissingCoordinates;

  /// No description provided for @mapNoListings.
  ///
  /// In en, this message translates to:
  /// **'No active shop listings yet. Vendor accounts need a saved shop profile to appear here.'**
  String get mapNoListings;

  /// No description provided for @mapNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No shops match this search or category.'**
  String get mapNoMatches;

  /// No description provided for @mapSomeMissingLocations.
  ///
  /// In en, this message translates to:
  /// **'Some shops need a saved map location before they can appear here.'**
  String get mapSomeMissingLocations;

  /// No description provided for @mapLocationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Showing the default area. Allow location to centre the map on you.'**
  String get mapLocationPrompt;

  /// No description provided for @mapLoadingNotice.
  ///
  /// In en, this message translates to:
  /// **'The map is still loading. Check your internet connection.'**
  String get mapLoadingNotice;

  /// No description provided for @mapRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh shop locations'**
  String get mapRefresh;

  /// No description provided for @mapLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to load shops: {error}'**
  String mapLoadFailure(String error);

  /// No description provided for @listTab.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get listTab;

  /// No description provided for @listSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get listSearching;

  /// No description provided for @listTryDifferent.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get listTryDifferent;

  /// No description provided for @offerActive.
  ///
  /// In en, this message translates to:
  /// **'Active offers'**
  String get offerActive;

  /// No description provided for @offerLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load offers'**
  String get offerLoadFailed;

  /// No description provided for @offerTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get offerTryAgain;

  /// No description provided for @offerNoneActive.
  ///
  /// In en, this message translates to:
  /// **'No active offers right now'**
  String get offerNoneActive;

  /// No description provided for @offerCheckBack.
  ///
  /// In en, this message translates to:
  /// **'Check back later for offers from local shops.'**
  String get offerCheckBack;

  /// Reference translation; review with a native speaker.
  ///
  /// In en, this message translates to:
  /// **'Search shops'**
  String get listSearchShops;

  /// No description provided for @listSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search shops, products, or categories...'**
  String get listSearchPlaceholder;

  /// No description provided for @listShops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get listShops;

  /// No description provided for @listProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get listProducts;

  /// No description provided for @listNearby.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get listNearby;

  /// No description provided for @shopName.
  ///
  /// In en, this message translates to:
  /// **'Shop name'**
  String get shopName;

  /// No description provided for @shopCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get shopCategory;

  /// No description provided for @shopAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get shopAddress;

  /// No description provided for @shopContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get shopContact;

  /// No description provided for @shopDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get shopDescription;

  /// No description provided for @shopOpenInMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get shopOpenInMaps;

  /// No description provided for @shopEnquire.
  ///
  /// In en, this message translates to:
  /// **'Enquire'**
  String get shopEnquire;

  /// No description provided for @shopEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit shop'**
  String get shopEdit;

  /// No description provided for @shopCreate.
  ///
  /// In en, this message translates to:
  /// **'Create shop'**
  String get shopCreate;

  /// No description provided for @shopLooksGood.
  ///
  /// In en, this message translates to:
  /// **'Looks good'**
  String get shopLooksGood;

  /// No description provided for @shopNoResults.
  ///
  /// In en, this message translates to:
  /// **'No shops found'**
  String get shopNoResults;

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get productName;

  /// No description provided for @productPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get productPrice;

  /// No description provided for @productDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get productDescription;

  /// No description provided for @productAddImage.
  ///
  /// In en, this message translates to:
  /// **'Add Product Image'**
  String get productAddImage;

  /// No description provided for @productImageSelected.
  ///
  /// In en, this message translates to:
  /// **'Image selected. Tap Save to upload.'**
  String get productImageSelected;

  /// No description provided for @productEnquire.
  ///
  /// In en, this message translates to:
  /// **'Enquire about this product'**
  String get productEnquire;

  /// No description provided for @productEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get productEdit;

  /// No description provided for @productDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete product'**
  String get productDelete;

  /// No description provided for @productDeleted.
  ///
  /// In en, this message translates to:
  /// **'Product deleted'**
  String get productDeleted;

  /// No description provided for @productSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get productSave;

  /// No description provided for @offerTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer title'**
  String get offerTitle;

  /// No description provided for @offerAdd.
  ///
  /// In en, this message translates to:
  /// **'Add offer'**
  String get offerAdd;

  /// No description provided for @offerDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get offerDelete;

  /// No description provided for @offerDeleted.
  ///
  /// In en, this message translates to:
  /// **'Offer deleted'**
  String get offerDeleted;

  /// No description provided for @offerValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get offerValidUntil;

  /// No description provided for @enquiryNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get enquiryNew;

  /// No description provided for @enquirySend.
  ///
  /// In en, this message translates to:
  /// **'Send enquiry'**
  String get enquirySend;

  /// No description provided for @enquiryCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get enquiryCancel;

  /// No description provided for @enquiryHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about stock, price or timing'**
  String get enquiryHint;

  /// Reference translation; review with a native speaker.
  ///
  /// In en, this message translates to:
  /// **'Enquiry sent to {shopName}.'**
  String enquirySent(String shopName);

  /// No description provided for @shopGeneric.
  ///
  /// In en, this message translates to:
  /// **'the shop'**
  String get shopGeneric;

  /// No description provided for @enquiryFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send enquiry: {error}'**
  String enquiryFailed(String error);

  /// No description provided for @enquiryReplySent.
  ///
  /// In en, this message translates to:
  /// **'Reply sent'**
  String get enquiryReplySent;

  /// No description provided for @enquiryMessageSent.
  ///
  /// In en, this message translates to:
  /// **'Message sent'**
  String get enquiryMessageSent;

  /// No description provided for @enquiryPleaseSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to view enquiries.'**
  String get enquiryPleaseSignIn;

  /// No description provided for @enquiryAtShop.
  ///
  /// In en, this message translates to:
  /// **'Enquire at {shopName}'**
  String enquiryAtShop(String shopName);

  /// No description provided for @enquiryAboutProduct.
  ///
  /// In en, this message translates to:
  /// **'About: {productName}'**
  String enquiryAboutProduct(String productName);

  /// No description provided for @enquiryGeneral.
  ///
  /// In en, this message translates to:
  /// **'General enquiry'**
  String get enquiryGeneral;

  /// No description provided for @vendorDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get vendorDashboard;

  /// No description provided for @vendorProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get vendorProducts;

  /// No description provided for @vendorOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get vendorOffers;

  /// No description provided for @vendorHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get vendorHelp;

  /// No description provided for @vendorEditShop.
  ///
  /// In en, this message translates to:
  /// **'Edit shop'**
  String get vendorEditShop;

  /// No description provided for @vendorYourShop.
  ///
  /// In en, this message translates to:
  /// **'Your shop'**
  String get vendorYourShop;

  /// No description provided for @vendorWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String vendorWelcome(String name);

  /// No description provided for @vendorManageDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage your shop, products, offers, and customer enquiries.'**
  String get vendorManageDescription;

  /// No description provided for @vendorShopSummary.
  ///
  /// In en, this message translates to:
  /// **'Shop summary'**
  String get vendorShopSummary;

  /// No description provided for @vendorNoProfile.
  ///
  /// In en, this message translates to:
  /// **'No shop profile yet'**
  String get vendorNoProfile;

  /// No description provided for @vendorSetupStorefront.
  ///
  /// In en, this message translates to:
  /// **'Set up your storefront details to start listing products.'**
  String get vendorSetupStorefront;

  /// No description provided for @vendorCreateShop.
  ///
  /// In en, this message translates to:
  /// **'Create your shop'**
  String get vendorCreateShop;

  /// No description provided for @vendorAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get vendorAddProduct;

  /// No description provided for @vendorDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get vendorDelete;

  /// No description provided for @vendorCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get vendorCancel;

  /// No description provided for @analyticsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh analytics'**
  String get analyticsRefresh;

  /// No description provided for @analyticsRefreshShort.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get analyticsRefreshShort;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analyticsTitle;

  /// No description provided for @profileSignOutPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get profileSignOutPrompt;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileSignOut;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileConfirmSignOut.
  ///
  /// In en, this message translates to:
  /// **'You can sign back in to access your account again.'**
  String get profileConfirmSignOut;

  /// No description provided for @profileYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get profileYourProfile;

  /// No description provided for @profileAccountPreferences.
  ///
  /// In en, this message translates to:
  /// **'Your account details and preferences.'**
  String get profileAccountPreferences;

  /// No description provided for @profileContactDetails.
  ///
  /// In en, this message translates to:
  /// **'Contact details'**
  String get profileContactDetails;

  /// No description provided for @profileInformationLinked.
  ///
  /// In en, this message translates to:
  /// **'The information linked to your account.'**
  String get profileInformationLinked;

  /// No description provided for @profileEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get profileEmailAddress;

  /// No description provided for @profilePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get profilePhoneNumber;

  /// No description provided for @profileNotProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get profileNotProvided;

  /// No description provided for @profileAccountType.
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get profileAccountType;

  /// No description provided for @profileSession.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get profileSession;

  /// No description provided for @profileSignOutDevice.
  ///
  /// In en, this message translates to:
  /// **'Sign out of Shopspot on this device.'**
  String get profileSignOutDevice;

  /// No description provided for @profileEmailMissing.
  ///
  /// In en, this message translates to:
  /// **'Email not provided'**
  String get profileEmailMissing;

  /// No description provided for @profileMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {date}'**
  String profileMemberSince(String date);

  /// No description provided for @profileVendorDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage your storefront and connect with customers.'**
  String get profileVendorDescription;

  /// No description provided for @profileCustomerDescription.
  ///
  /// In en, this message translates to:
  /// **'Discover local shops and keep your enquiries in one place.'**
  String get profileCustomerDescription;

  /// No description provided for @profileDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Shopspot User'**
  String get profileDefaultName;

  /// No description provided for @profileAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'{role} account'**
  String profileAccountLabel(String role);

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Joe'**
  String get supportTitle;

  /// No description provided for @supportContactTeam.
  ///
  /// In en, this message translates to:
  /// **'Contact the team'**
  String get supportContactTeam;

  /// No description provided for @supportContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get supportContinue;

  /// No description provided for @supportNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get supportNewChat;

  /// No description provided for @supportEndChat.
  ///
  /// In en, this message translates to:
  /// **'End chat'**
  String get supportEndChat;

  /// No description provided for @supportEndDeletePrompt.
  ///
  /// In en, this message translates to:
  /// **'End and delete this chat?'**
  String get supportEndDeletePrompt;

  /// No description provided for @supportSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get supportSendMessage;

  /// No description provided for @supportPromptGeneral.
  ///
  /// In en, this message translates to:
  /// **'What can you help me with?'**
  String get supportPromptGeneral;

  /// No description provided for @supportPromptProduct.
  ///
  /// In en, this message translates to:
  /// **'Help me find a product'**
  String get supportPromptProduct;

  /// No description provided for @supportPromptShop.
  ///
  /// In en, this message translates to:
  /// **'How do I manage my shop?'**
  String get supportPromptShop;

  /// No description provided for @assistantAskHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about shops, products, offers...'**
  String get assistantAskHint;

  /// No description provided for @supportIdleTitle.
  ///
  /// In en, this message translates to:
  /// **'Still there? Choose what to do with this chat.'**
  String get supportIdleTitle;

  /// No description provided for @supportIdleExpiry.
  ///
  /// In en, this message translates to:
  /// **'Chats inactive for 30 days are deleted automatically.'**
  String get supportIdleExpiry;

  /// No description provided for @supportLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to load conversation: {error}'**
  String supportLoadFailure(String error);

  /// No description provided for @supportEndFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not end chat: {error}'**
  String supportEndFailure(String error);

  /// No description provided for @supportStartFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not start a new chat: {error}'**
  String supportStartFailure(String error);

  /// No description provided for @supportEndDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'This conversation and its messages will be deleted now.'**
  String get supportEndDeleteContent;

  /// No description provided for @assistantWelcome.
  ///
  /// In en, this message translates to:
  /// **'Hi. Ask me how to use LocalBiz, or about shops and products near you. I answer from the app\'s data only.'**
  String get assistantWelcome;

  /// No description provided for @assistantFooter.
  ///
  /// In en, this message translates to:
  /// **'Replies come from the app\'s data only.'**
  String get assistantFooter;

  /// No description provided for @assistantLimit.
  ///
  /// In en, this message translates to:
  /// **'You have reached today\'s limit. Try again tomorrow.'**
  String get assistantLimit;

  /// No description provided for @assistantUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The help assistant is unavailable right now.'**
  String get assistantUnavailable;

  /// No description provided for @assistantTimeout.
  ///
  /// In en, this message translates to:
  /// **'The help assistant took too long. Try again.'**
  String get assistantTimeout;

  /// No description provided for @assistantSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again.'**
  String get assistantSignIn;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @commonUnknownShop.
  ///
  /// In en, this message translates to:
  /// **'Unknown shop'**
  String get commonUnknownShop;

  /// No description provided for @errorSearch.
  ///
  /// In en, this message translates to:
  /// **'Search failed: {error}'**
  String errorSearch(String error);

  /// No description provided for @errorLoadShops.
  ///
  /// In en, this message translates to:
  /// **'Failed to load shops: {error}'**
  String errorLoadShops(String error);

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get errorNetwork;

  /// No description provided for @languageNameEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageNameEn;

  /// No description provided for @languageNameKn.
  ///
  /// In en, this message translates to:
  /// **'ಕನ್ನಡ'**
  String get languageNameKn;

  /// No description provided for @languageNameHi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageNameHi;

  /// No description provided for @languageButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get languageButtonTooltip;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'kn'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
