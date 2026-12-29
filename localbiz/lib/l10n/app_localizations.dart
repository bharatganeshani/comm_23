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

  /// No description provided for @navShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get navShop;

  /// No description provided for @productItems.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get productItems;

  /// No description provided for @offerEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Offer'**
  String get offerEdit;

  /// No description provided for @commonChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get commonChange;

  /// No description provided for @shopAddPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add shop photos'**
  String get shopAddPhotos;

  /// No description provided for @shopMapLocationVisible.
  ///
  /// In en, this message translates to:
  /// **'Location appears on customer map'**
  String get shopMapLocationVisible;

  /// No description provided for @shopMapLocationMissing.
  ///
  /// In en, this message translates to:
  /// **'Add a map pin to appear on customer map'**
  String get shopMapLocationMissing;

  /// No description provided for @shopCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location ({coordinates})'**
  String shopCurrentLocation(String coordinates);

  /// No description provided for @shopCoordinatesCaptured.
  ///
  /// In en, this message translates to:
  /// **'Coordinates captured. Add a street address if you want it shown to customers.'**
  String get shopCoordinatesCaptured;

  /// No description provided for @shopLocationAdded.
  ///
  /// In en, this message translates to:
  /// **'Location added to your shop.'**
  String get shopLocationAdded;

  /// No description provided for @shopLocationTimeout.
  ///
  /// In en, this message translates to:
  /// **'Location timed out. Allow location access in your browser/device settings and try again.'**
  String get shopLocationTimeout;

  /// No description provided for @shopTurnOnLocation.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services, then try again.'**
  String get shopTurnOnLocation;

  /// No description provided for @shopLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not get location. Allow location access in your browser/device settings. On web, use localhost or HTTPS.'**
  String get shopLocationUnavailable;

  /// No description provided for @shopLocationBlocked.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Enable it in your browser or system settings.'**
  String get shopLocationBlocked;

  /// No description provided for @shopLocationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission was denied.'**
  String get shopLocationDenied;

  /// No description provided for @commonNetworkRetry.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get commonNetworkRetry;

  /// No description provided for @commonOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete that action. Please try again.'**
  String get commonOperationFailed;

  /// No description provided for @shopCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Shop created successfully'**
  String get shopCreatedSuccess;

  /// No description provided for @shopUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Shop updated successfully'**
  String get shopUpdatedSuccess;

  /// No description provided for @shopSaveBlocked.
  ///
  /// In en, this message translates to:
  /// **'Save was blocked. Check the database policies for shops.'**
  String get shopSaveBlocked;

  /// No description provided for @shopSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed: {error}'**
  String shopSaveFailed(String error);

  /// No description provided for @shopPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'YOUR SHOP CARD'**
  String get shopPreviewLabel;

  /// No description provided for @shopPhotosAdded.
  ///
  /// In en, this message translates to:
  /// **'{count} shop photos added'**
  String shopPhotosAdded(String count);

  /// No description provided for @shopGettingLocation.
  ///
  /// In en, this message translates to:
  /// **'Getting location...'**
  String get shopGettingLocation;

  /// No description provided for @shopUseMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get shopUseMyLocation;

  /// No description provided for @shopDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Tell customers about your shop'**
  String get shopDescriptionHint;

  /// No description provided for @shopAddressHint.
  ///
  /// In en, this message translates to:
  /// **'123 Main Street, City'**
  String get shopAddressHint;

  /// No description provided for @shopAddressInstruction.
  ///
  /// In en, this message translates to:
  /// **'We’ll find this shop on the map automatically when you save. Enter the full street address for the most accurate location.'**
  String get shopAddressInstruction;

  /// No description provided for @shopNameHint.
  ///
  /// In en, this message translates to:
  /// **'My Awesome Shop'**
  String get shopNameHint;

  /// No description provided for @shopCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get shopCategoryLabel;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @categoryStationery.
  ///
  /// In en, this message translates to:
  /// **'Stationery'**
  String get categoryStationery;

  /// No description provided for @categoryClothing.
  ///
  /// In en, this message translates to:
  /// **'Clothing'**
  String get categoryClothing;

  /// No description provided for @categoryFootwear.
  ///
  /// In en, this message translates to:
  /// **'Footwear'**
  String get categoryFootwear;

  /// No description provided for @categoryElectronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get categoryElectronics;

  /// No description provided for @categoryGrocery.
  ///
  /// In en, this message translates to:
  /// **'Grocery'**
  String get categoryGrocery;

  /// No description provided for @categoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get categoryFood;

  /// No description provided for @categoryPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get categoryPharmacy;

  /// No description provided for @categorySalon.
  ///
  /// In en, this message translates to:
  /// **'Salon'**
  String get categorySalon;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @customerGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String customerGreeting(String name);

  /// No description provided for @customerIntro.
  ///
  /// In en, this message translates to:
  /// **'Discover trusted shops, products, and offers near you.'**
  String get customerIntro;

  /// No description provided for @customerExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get customerExplore;

  /// No description provided for @customerLocationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location access denied. Showing all shops without distance.'**
  String get customerLocationDenied;

  /// No description provided for @customerNoNearbyHelp.
  ///
  /// In en, this message translates to:
  /// **'Local shops will appear here as vendors join Shopspot.'**
  String get customerNoNearbyHelp;

  /// No description provided for @customerNoNearbyFound.
  ///
  /// In en, this message translates to:
  /// **'No shops found nearby'**
  String get customerNoNearbyFound;

  /// No description provided for @customerLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to get location'**
  String get customerLocationUnavailable;

  /// No description provided for @customerShowAllLocations.
  ///
  /// In en, this message translates to:
  /// **'Show all shop locations'**
  String get customerShowAllLocations;

  /// No description provided for @customerViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get customerViewAll;

  /// No description provided for @productCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Product created successfully'**
  String get productCreatedSuccess;

  /// No description provided for @productUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Product updated successfully'**
  String get productUpdatedSuccess;

  /// No description provided for @productSaveBlocked.
  ///
  /// In en, this message translates to:
  /// **'Save was blocked. Check the database policies for products.'**
  String get productSaveBlocked;

  /// No description provided for @productSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed: {error}'**
  String productSaveFailed(String error);

  /// No description provided for @productUploadProgress.
  ///
  /// In en, this message translates to:
  /// **'Uploading image… this can take up to 45 seconds.'**
  String get productUploadProgress;

  /// No description provided for @productDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe your product'**
  String get productDescriptionHint;

  /// No description provided for @productVisibleToCustomers.
  ///
  /// In en, this message translates to:
  /// **'Visible to customers'**
  String get productVisibleToCustomers;

  /// No description provided for @productRequiredName.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get productRequiredName;

  /// No description provided for @offerTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 20% Off All Items'**
  String get offerTitleHint;

  /// No description provided for @offerTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get offerTitleRequired;

  /// No description provided for @offerDiscountHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 20% OFF'**
  String get offerDiscountHint;

  /// No description provided for @offerTermsHint.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions...'**
  String get offerTermsHint;

  /// No description provided for @offerCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Offer created successfully'**
  String get offerCreatedSuccess;

  /// No description provided for @offerUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Offer updated successfully'**
  String get offerUpdatedSuccess;

  /// No description provided for @offerFailure.
  ///
  /// In en, this message translates to:
  /// **'Offer save failed: {error}'**
  String offerFailure(String error);

  /// No description provided for @productNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Blue T-Shirt'**
  String get productNameHint;

  /// No description provided for @enquiryCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer enquiry'**
  String get enquiryCustomerTitle;

  /// No description provided for @shopOwner.
  ///
  /// In en, this message translates to:
  /// **'shop owner'**
  String get shopOwner;

  /// No description provided for @enquiryToShopOwner.
  ///
  /// In en, this message translates to:
  /// **'To {recipient}'**
  String enquiryToShopOwner(String recipient);

  /// No description provided for @enquiryForRecipient.
  ///
  /// In en, this message translates to:
  /// **'For {recipient}'**
  String enquiryForRecipient(String recipient);

  /// No description provided for @enquiryReplied.
  ///
  /// In en, this message translates to:
  /// **'Replied'**
  String get enquiryReplied;

  /// No description provided for @enquiryNeedsReply.
  ///
  /// In en, this message translates to:
  /// **'Needs reply'**
  String get enquiryNeedsReply;

  /// No description provided for @enquiryShopReplied.
  ///
  /// In en, this message translates to:
  /// **'Shop replied'**
  String get enquiryShopReplied;

  /// No description provided for @enquiryAwaitingReply.
  ///
  /// In en, this message translates to:
  /// **'Awaiting reply'**
  String get enquiryAwaitingReply;

  /// No description provided for @enquiryReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get enquiryReceived;

  /// No description provided for @enquirySentStatus.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get enquirySentStatus;

  /// No description provided for @enquiryProductPrefix.
  ///
  /// In en, this message translates to:
  /// **'Product: {product}'**
  String enquiryProductPrefix(String product);

  /// No description provided for @offerValidUntilDate.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}'**
  String offerValidUntilDate(String date);

  /// No description provided for @productAvailabilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get productAvailabilityLabel;

  /// No description provided for @supportAskJoe.
  ///
  /// In en, this message translates to:
  /// **'Ask Joe'**
  String get supportAskJoe;

  /// No description provided for @locationNearbyMap.
  ///
  /// In en, this message translates to:
  /// **'Nearby Map'**
  String get locationNearbyMap;

  /// No description provided for @customerLoadFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data: {error}'**
  String customerLoadFailure(String error);

  /// No description provided for @customerNearbyShops.
  ///
  /// In en, this message translates to:
  /// **'Nearby shops'**
  String get customerNearbyShops;

  /// No description provided for @customerNoNearbyShops.
  ///
  /// In en, this message translates to:
  /// **'No nearby shops yet'**
  String get customerNoNearbyShops;

  /// No description provided for @customerNearbyShopsHelp.
  ///
  /// In en, this message translates to:
  /// **'Allow location access to find shops around you.'**
  String get customerNearbyShopsHelp;

  /// No description provided for @customerLatestProducts.
  ///
  /// In en, this message translates to:
  /// **'Latest products'**
  String get customerLatestProducts;

  /// No description provided for @customerNoProducts.
  ///
  /// In en, this message translates to:
  /// **'No products listed yet'**
  String get customerNoProducts;

  /// No description provided for @customerLatestProductsHelp.
  ///
  /// In en, this message translates to:
  /// **'Latest items from local stores will appear here.'**
  String get customerLatestProductsHelp;

  /// No description provided for @customerActiveOffers.
  ///
  /// In en, this message translates to:
  /// **'Active offers'**
  String get customerActiveOffers;

  /// No description provided for @customerNoActiveOffers.
  ///
  /// In en, this message translates to:
  /// **'No active offers right now'**
  String get customerNoActiveOffers;

  /// No description provided for @customerOffersHelp.
  ///
  /// In en, this message translates to:
  /// **'Check back soon for deals from nearby shops.'**
  String get customerOffersHelp;

  /// No description provided for @productNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productNameLabel;

  /// No description provided for @productDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get productDescriptionLabel;

  /// No description provided for @productPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get productPriceLabel;

  /// No description provided for @productUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Product'**
  String get productUpdate;

  /// No description provided for @productAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get productAdd;

  /// No description provided for @offerTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Offer Title'**
  String get offerTitleLabel;

  /// No description provided for @offerDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get offerDiscountLabel;

  /// No description provided for @offerDescriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get offerDescriptionOptional;

  /// No description provided for @offerUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Offer'**
  String get offerUpdate;

  /// No description provided for @offerAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add Offer'**
  String get offerAddAction;

  /// No description provided for @shopNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Shop Name'**
  String get shopNameLabel;

  /// No description provided for @shopDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get shopDescriptionLabel;

  /// No description provided for @shopAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get shopAddressLabel;

  /// No description provided for @shopContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get shopContactLabel;

  /// No description provided for @shopCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create Shop'**
  String get shopCreateAction;

  /// No description provided for @shopUpdateAction.
  ///
  /// In en, this message translates to:
  /// **'Update Shop'**
  String get shopUpdateAction;

  /// No description provided for @shopRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get shopRemovePhoto;

  /// No description provided for @shopImageReadFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not open or read that image: {error}'**
  String shopImageReadFailure(String error);

  /// No description provided for @analyticsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh analytics'**
  String get analyticsRefresh;

  /// No description provided for @analyticsFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load analytics'**
  String get analyticsFailed;

  /// No description provided for @analyticsNoActivity.
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get analyticsNoActivity;

  /// No description provided for @analyticsNoActivityHelp.
  ///
  /// In en, this message translates to:
  /// **'Views appear here when customers open your shop.'**
  String get analyticsNoActivityHelp;

  /// No description provided for @analyticsShopViews.
  ///
  /// In en, this message translates to:
  /// **'Shop views'**
  String get analyticsShopViews;

  /// No description provided for @analyticsProductViews.
  ///
  /// In en, this message translates to:
  /// **'Product views'**
  String get analyticsProductViews;

  /// No description provided for @analyticsOfferClicks.
  ///
  /// In en, this message translates to:
  /// **'Offer clicks'**
  String get analyticsOfferClicks;

  /// No description provided for @analyticsShopViews7Days.
  ///
  /// In en, this message translates to:
  /// **'Shop views, last 7 days'**
  String get analyticsShopViews7Days;

  /// No description provided for @analyticsTopProducts.
  ///
  /// In en, this message translates to:
  /// **'Top products'**
  String get analyticsTopProducts;

  /// No description provided for @analyticsCustomerActions.
  ///
  /// In en, this message translates to:
  /// **'What customers do'**
  String get analyticsCustomerActions;

  /// No description provided for @analyticsOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get analyticsOther;

  /// No description provided for @analyticsBusiestHours.
  ///
  /// In en, this message translates to:
  /// **'Busiest hours'**
  String get analyticsBusiestHours;

  /// No description provided for @analyticsViewsOn.
  ///
  /// In en, this message translates to:
  /// **'Views on {date}'**
  String analyticsViewsOn(String date);

  /// No description provided for @analyticsViewsAt.
  ///
  /// In en, this message translates to:
  /// **'Views at {hour}:00'**
  String analyticsViewsAt(String hour);

  /// No description provided for @analyticsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading analytics...'**
  String get analyticsLoading;

  /// No description provided for @analyticsDemoBanner.
  ///
  /// In en, this message translates to:
  /// **'Demo data — sample activity for preview'**
  String get analyticsDemoBanner;

  /// No description provided for @analyticsRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get analyticsRetry;

  /// No description provided for @analyticsEnquiryRate.
  ///
  /// In en, this message translates to:
  /// **'Enquiry rate'**
  String get analyticsEnquiryRate;

  /// No description provided for @analyticsNoViews.
  ///
  /// In en, this message translates to:
  /// **'No views yet'**
  String get analyticsNoViews;

  /// No description provided for @analyticsEnquiriesOfViews.
  ///
  /// In en, this message translates to:
  /// **'{enquiries} enquiries / {views} shop views'**
  String analyticsEnquiriesOfViews(String enquiries, String views);

  /// No description provided for @analyticsTapDay.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to see events'**
  String get analyticsTapDay;

  /// No description provided for @analyticsTapProduct.
  ///
  /// In en, this message translates to:
  /// **'Tap a product to see its views'**
  String get analyticsTapProduct;

  /// No description provided for @analyticsTapSlice.
  ///
  /// In en, this message translates to:
  /// **'Tap a slice to see events of that type'**
  String get analyticsTapSlice;

  /// No description provided for @analyticsTapHour.
  ///
  /// In en, this message translates to:
  /// **'Tap an hour to see events at that time'**
  String get analyticsTapHour;

  /// No description provided for @analyticsOfferViews.
  ///
  /// In en, this message translates to:
  /// **'Offer views'**
  String get analyticsOfferViews;

  /// No description provided for @analyticsNoChartActivity.
  ///
  /// In en, this message translates to:
  /// **'No activity yet. Views appear here when customers open your shop.'**
  String get analyticsNoChartActivity;

  /// No description provided for @analyticsShopViewsCaption.
  ///
  /// In en, this message translates to:
  /// **'Shop views'**
  String get analyticsShopViewsCaption;

  /// No description provided for @analyticsProductViewsCaption.
  ///
  /// In en, this message translates to:
  /// **'Product views'**
  String get analyticsProductViewsCaption;

  /// No description provided for @analyticsEnquiriesCaption.
  ///
  /// In en, this message translates to:
  /// **'Enquiries'**
  String get analyticsEnquiriesCaption;

  /// No description provided for @analyticsEventCount.
  ///
  /// In en, this message translates to:
  /// **'{count} events'**
  String analyticsEventCount(String count);

  /// No description provided for @analyticsLatest100.
  ///
  /// In en, this message translates to:
  /// **'Showing the latest 100 events.'**
  String get analyticsLatest100;

  /// No description provided for @analyticsNoEventsSelected.
  ///
  /// In en, this message translates to:
  /// **'No events for this selection.'**
  String get analyticsNoEventsSelected;

  /// No description provided for @mapZoomPrompt.
  ///
  /// In en, this message translates to:
  /// **'Zoom in to see shops nearby.'**
  String get mapZoomPrompt;

  /// No description provided for @mapNoShopsNearby.
  ///
  /// In en, this message translates to:
  /// **'No shops in this area'**
  String get mapNoShopsNearby;

  /// No description provided for @mapPanZoomPrompt.
  ///
  /// In en, this message translates to:
  /// **'Pan or zoom to find shops nearby.'**
  String get mapPanZoomPrompt;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @commonViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get commonViewAll;

  /// No description provided for @searchFailure.
  ///
  /// In en, this message translates to:
  /// **'Search failed: {error}'**
  String searchFailure(String error);

  /// No description provided for @searchNoProducts.
  ///
  /// In en, this message translates to:
  /// **'No products found'**
  String get searchNoProducts;

  /// No description provided for @shopNoProductsYet.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get shopNoProductsYet;

  /// No description provided for @shopNoProductsHelp.
  ///
  /// In en, this message translates to:
  /// **'Products will appear here when the vendor adds them.'**
  String get shopNoProductsHelp;

  /// No description provided for @shopNoOffers.
  ///
  /// In en, this message translates to:
  /// **'No offers available'**
  String get shopNoOffers;

  /// No description provided for @shopNoOffersHelp.
  ///
  /// In en, this message translates to:
  /// **'Check back soon for deals from this shop.'**
  String get shopNoOffersHelp;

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

  /// No description provided for @authSignInFailure.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed. Please try again.'**
  String get authSignInFailure;

  /// No description provided for @authNetworkFailure.
  ///
  /// In en, this message translates to:
  /// **'Unable to sign in. Check your internet connection.'**
  String get authNetworkFailure;

  /// No description provided for @authRegisterFailure.
  ///
  /// In en, this message translates to:
  /// **'Registration failed. Please try again.'**
  String get authRegisterFailure;

  /// No description provided for @authRegisterNetworkFailure.
  ///
  /// In en, this message translates to:
  /// **'Registration failed. Check your connection and try again.'**
  String get authRegisterNetworkFailure;

  /// No description provided for @authResetFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not send reset email. Please try again.'**
  String get authResetFailure;

  /// No description provided for @authSignOutFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not sign out. Please try again.'**
  String get authSignOutFailure;

  /// No description provided for @authIncorrectCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authIncorrectCredentials;

  /// No description provided for @authVerifyBeforeSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please verify your email address before signing in.'**
  String get authVerifyBeforeSignIn;

  /// No description provided for @authAccountExists.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get authAccountExists;

  /// No description provided for @authTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment and try again.'**
  String get authTooManyAttempts;

  /// No description provided for @authUnknownFailure.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authUnknownFailure;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String validationRequired(String field);

  /// No description provided for @validationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get validationEmailRequired;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get validationEmailInvalid;

  /// No description provided for @validationPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get validationPhoneRequired;

  /// No description provided for @validationPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get validationPhoneInvalid;

  /// No description provided for @validationPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get validationPasswordRequired;

  /// No description provided for @validationPasswordMin.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least {count} characters'**
  String validationPasswordMin(String count);

  /// No description provided for @validationConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get validationConfirmPassword;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationPasswordMismatch;

  /// No description provided for @validationPriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Price is required'**
  String get validationPriceRequired;

  /// No description provided for @validationPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive price'**
  String get validationPriceInvalid;

  /// No description provided for @validationMessageRequired.
  ///
  /// In en, this message translates to:
  /// **'Message is required'**
  String get validationMessageRequired;

  /// No description provided for @validationEnquiryMin.
  ///
  /// In en, this message translates to:
  /// **'Enter at least {count} characters so the shop knows what you need.'**
  String validationEnquiryMin(String count);

  /// No description provided for @validationReplyRequired.
  ///
  /// In en, this message translates to:
  /// **'Reply is required'**
  String get validationReplyRequired;

  /// No description provided for @validationReplyMin.
  ///
  /// In en, this message translates to:
  /// **'Reply must be at least {count} character.'**
  String validationReplyMin(String count);

  /// No description provided for @validationMaxChars.
  ///
  /// In en, this message translates to:
  /// **'Keep it under {count} characters.'**
  String validationMaxChars(String count);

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

  /// No description provided for @enquiriesMyTitle.
  ///
  /// In en, this message translates to:
  /// **'My enquiries'**
  String get enquiriesMyTitle;

  /// No description provided for @enquiriesPleaseSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to view your enquiries.'**
  String get enquiriesPleaseSignIn;

  /// No description provided for @enquiriesCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load enquiries'**
  String get enquiriesCouldNotLoad;

  /// No description provided for @enquiriesTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get enquiriesTryAgain;

  /// No description provided for @enquiriesNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get enquiriesNew;

  /// No description provided for @enquiriesYourConversations.
  ///
  /// In en, this message translates to:
  /// **'Your conversations'**
  String get enquiriesYourConversations;

  /// No description provided for @enquiriesCustomerEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask a local shop about a product, price, or availability.'**
  String get enquiriesCustomerEmptySubtitle;

  /// No description provided for @enquiriesCustomerCount.
  ///
  /// In en, this message translates to:
  /// **'{count} conversations with local shops'**
  String enquiriesCustomerCount(String count);

  /// No description provided for @enquiriesNoneYet.
  ///
  /// In en, this message translates to:
  /// **'No enquiries yet'**
  String get enquiriesNoneYet;

  /// No description provided for @enquiriesStartConversation.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation with a shop. Your messages and replies will appear here.'**
  String get enquiriesStartConversation;

  /// No description provided for @enquiriesFindShop.
  ///
  /// In en, this message translates to:
  /// **'Find a shop'**
  String get enquiriesFindShop;

  /// No description provided for @enquiriesNothingFiltered.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this filter'**
  String get enquiriesNothingFiltered;

  /// No description provided for @enquiriesChooseFilter.
  ///
  /// In en, this message translates to:
  /// **'Choose another filter to see your conversations.'**
  String get enquiriesChooseFilter;

  /// No description provided for @enquiriesAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get enquiriesAll;

  /// No description provided for @enquiriesWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get enquiriesWaiting;

  /// No description provided for @enquiriesNeedsReply.
  ///
  /// In en, this message translates to:
  /// **'Needs reply'**
  String get enquiriesNeedsReply;

  /// No description provided for @enquiriesReplied.
  ///
  /// In en, this message translates to:
  /// **'Replied'**
  String get enquiriesReplied;

  /// No description provided for @enquiriesVendorTitle.
  ///
  /// In en, this message translates to:
  /// **'Enquiries'**
  String get enquiriesVendorTitle;

  /// No description provided for @enquiriesCustomerConversations.
  ///
  /// In en, this message translates to:
  /// **'Customer conversations'**
  String get enquiriesCustomerConversations;

  /// No description provided for @enquiriesVendorEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customer questions about your shop and products will appear here.'**
  String get enquiriesVendorEmptySubtitle;

  /// No description provided for @enquiriesWaitingForReply.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting for your reply'**
  String enquiriesWaitingForReply(String count);

  /// No description provided for @enquiriesNoCustomerYet.
  ///
  /// In en, this message translates to:
  /// **'No customer enquiries yet'**
  String get enquiriesNoCustomerYet;

  /// No description provided for @enquiriesCustomerStart.
  ///
  /// In en, this message translates to:
  /// **'When a customer contacts your shop, the conversation will show up here.'**
  String get enquiriesCustomerStart;

  /// No description provided for @enquiriesNoConversationsFiltered.
  ///
  /// In en, this message translates to:
  /// **'No conversations in this filter'**
  String get enquiriesNoConversationsFiltered;

  /// No description provided for @enquiriesChooseCustomerFilter.
  ///
  /// In en, this message translates to:
  /// **'Choose another filter to see customer messages.'**
  String get enquiriesChooseCustomerFilter;

  /// No description provided for @threadReplySent.
  ///
  /// In en, this message translates to:
  /// **'Reply sent'**
  String get threadReplySent;

  /// No description provided for @threadMessageSent.
  ///
  /// In en, this message translates to:
  /// **'Message sent'**
  String get threadMessageSent;

  /// No description provided for @threadSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send message: {error}'**
  String threadSendFailed(String error);

  /// No description provided for @threadTitleFallback.
  ///
  /// In en, this message translates to:
  /// **'Enquiry'**
  String get threadTitleFallback;

  /// No description provided for @threadReplied.
  ///
  /// In en, this message translates to:
  /// **'Replied'**
  String get threadReplied;

  /// No description provided for @threadOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get threadOpen;

  /// No description provided for @threadLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Error loading replies'**
  String get threadLoadFailed;

  /// No description provided for @threadReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Reply to customer...'**
  String get threadReplyHint;

  /// No description provided for @threadMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Message the shop...'**
  String get threadMessageHint;

  /// No description provided for @threadCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get threadCustomer;

  /// No description provided for @threadYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get threadYou;

  /// No description provided for @threadShopOwner.
  ///
  /// In en, this message translates to:
  /// **'Shop owner'**
  String get threadShopOwner;

  /// No description provided for @threadAboutProduct.
  ///
  /// In en, this message translates to:
  /// **'About: {productName}'**
  String threadAboutProduct(String productName);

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

  /// No description provided for @vendorLoadingShop.
  ///
  /// In en, this message translates to:
  /// **'Loading shop...'**
  String get vendorLoadingShop;

  /// No description provided for @vendorNoShop.
  ///
  /// In en, this message translates to:
  /// **'No shop yet'**
  String get vendorNoShop;

  /// No description provided for @vendorCreateShopFirst.
  ///
  /// In en, this message translates to:
  /// **'Create a shop first to start adding products.'**
  String get vendorCreateShopFirst;

  /// No description provided for @vendorCreateShopFirstOffers.
  ///
  /// In en, this message translates to:
  /// **'Create a shop first to start adding offers.'**
  String get vendorCreateShopFirstOffers;

  /// No description provided for @productDeletePrompt.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}?'**
  String productDeletePrompt(String name);

  /// No description provided for @productDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete product: {error}'**
  String productDeleteFailed(String error);

  /// No description provided for @productAvailableNow.
  ///
  /// In en, this message translates to:
  /// **'{name} is now available'**
  String productAvailableNow(String name);

  /// No description provided for @productUnavailableNow.
  ///
  /// In en, this message translates to:
  /// **'{name} is now unavailable'**
  String productUnavailableNow(String name);

  /// No description provided for @productAvailabilityFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update availability: {error}'**
  String productAvailabilityFailed(String error);

  /// No description provided for @offerDeletePrompt.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {title}?'**
  String offerDeletePrompt(String title);

  /// No description provided for @offerDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete offer: {error}'**
  String offerDeleteFailed(String error);

  /// No description provided for @offerErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading offers'**
  String get offerErrorLoading;

  /// No description provided for @offerNoItems.
  ///
  /// In en, this message translates to:
  /// **'No offers yet'**
  String get offerNoItems;

  /// No description provided for @offerAttractCustomers.
  ///
  /// In en, this message translates to:
  /// **'Add your first offer to attract customers.'**
  String get offerAttractCustomers;

  /// No description provided for @productErrorLoading.
  ///
  /// In en, this message translates to:
  /// **'Error loading products'**
  String get productErrorLoading;

  /// No description provided for @productNoItems.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get productNoItems;

  /// No description provided for @productStartSelling.
  ///
  /// In en, this message translates to:
  /// **'Add your first product to start selling.'**
  String get productStartSelling;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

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

  /// No description provided for @supportVoiceStart.
  ///
  /// In en, this message translates to:
  /// **'Start voice input'**
  String get supportVoiceStart;

  /// No description provided for @supportVoiceStop.
  ///
  /// In en, this message translates to:
  /// **'Stop voice input'**
  String get supportVoiceStop;

  /// No description provided for @supportVoiceListening.
  ///
  /// In en, this message translates to:
  /// **'Listening… speak your question'**
  String get supportVoiceListening;

  /// No description provided for @supportVoicePreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing voice recognition…'**
  String get supportVoicePreparing;

  /// No description provided for @supportVoiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice input is unavailable. Check microphone and speech recognition permissions.'**
  String get supportVoiceUnavailable;

  /// No description provided for @supportVoiceLocaleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This language is not available for voice input on this device.'**
  String get supportVoiceLocaleUnavailable;

  /// No description provided for @supportVoiceReply.
  ///
  /// In en, this message translates to:
  /// **'Read answer aloud'**
  String get supportVoiceReply;

  /// No description provided for @supportVoicePlaybackUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Spoken replies are unavailable on this device.'**
  String get supportVoicePlaybackUnavailable;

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

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get commonOpen;

  /// No description provided for @commonClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get commonClosed;

  /// No description provided for @shopOpenMapsButton.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get shopOpenMapsButton;

  /// No description provided for @productInStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get productInStock;

  /// No description provided for @productOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get productOutOfStock;

  /// No description provided for @commonDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get commonDescription;

  /// No description provided for @shopDetails.
  ///
  /// In en, this message translates to:
  /// **'Shop details'**
  String get shopDetails;

  /// No description provided for @commonContactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact: {number}'**
  String commonContactNumber(String number);

  /// No description provided for @productEnquireButton.
  ///
  /// In en, this message translates to:
  /// **'Enquire about this product'**
  String get productEnquireButton;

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
