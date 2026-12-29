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
  String get navShop => 'Shop';

  @override
  String get productItems => 'Products';

  @override
  String get offerEdit => 'Edit Offer';

  @override
  String get commonChange => 'Change';

  @override
  String get shopAddPhotos => 'Add shop photos';

  @override
  String get shopMapLocationVisible => 'Location appears on customer map';

  @override
  String get shopMapLocationMissing =>
      'Add a map pin to appear on customer map';

  @override
  String shopCurrentLocation(String coordinates) {
    return 'Current location ($coordinates)';
  }

  @override
  String get shopCoordinatesCaptured =>
      'Coordinates captured. Add a street address if you want it shown to customers.';

  @override
  String get shopLocationAdded => 'Location added to your shop.';

  @override
  String get shopLocationTimeout =>
      'Location timed out. Allow location access in your browser/device settings and try again.';

  @override
  String get shopTurnOnLocation => 'Turn on location services, then try again.';

  @override
  String get shopLocationUnavailable =>
      'Could not get location. Allow location access in your browser/device settings. On web, use localhost or HTTPS.';

  @override
  String get shopLocationBlocked =>
      'Location permission is blocked. Enable it in your browser or system settings.';

  @override
  String get shopLocationDenied => 'Location permission was denied.';

  @override
  String get commonNetworkRetry =>
      'Check your internet connection and try again.';

  @override
  String get commonOperationFailed =>
      'Could not complete that action. Please try again.';

  @override
  String get shopCreatedSuccess => 'Shop created successfully';

  @override
  String get shopUpdatedSuccess => 'Shop updated successfully';

  @override
  String get shopSaveBlocked =>
      'Save was blocked. Check the database policies for shops.';

  @override
  String shopSaveFailed(String error) {
    return 'Save failed: $error';
  }

  @override
  String get shopPreviewLabel => 'YOUR SHOP CARD';

  @override
  String shopPhotosAdded(String count) {
    return '$count shop photos added';
  }

  @override
  String get shopGettingLocation => 'Getting location...';

  @override
  String get shopUseMyLocation => 'Use my location';

  @override
  String get shopDescriptionHint => 'Tell customers about your shop';

  @override
  String get shopAddressHint => '123 Main Street, City';

  @override
  String get shopAddressInstruction =>
      'We’ll find this shop on the map automatically when you save. Enter the full street address for the most accurate location.';

  @override
  String get shopNameHint => 'My Awesome Shop';

  @override
  String get shopCategoryLabel => 'Category';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryStationery => 'Stationery';

  @override
  String get categoryClothing => 'Clothing';

  @override
  String get categoryFootwear => 'Footwear';

  @override
  String get categoryElectronics => 'Electronics';

  @override
  String get categoryGrocery => 'Grocery';

  @override
  String get categoryFood => 'Food';

  @override
  String get categoryPharmacy => 'Pharmacy';

  @override
  String get categorySalon => 'Salon';

  @override
  String get categoryOther => 'Other';

  @override
  String customerGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get customerIntro =>
      'Discover trusted shops, products, and offers near you.';

  @override
  String get customerExplore => 'Explore';

  @override
  String get customerLocationDenied =>
      'Location access denied. Showing all shops without distance.';

  @override
  String get customerNoNearbyHelp =>
      'Local shops will appear here as vendors join Shopspot.';

  @override
  String get customerNoNearbyFound => 'No shops found nearby';

  @override
  String get customerLocationUnavailable => 'Unable to get location';

  @override
  String get customerShowAllLocations => 'Show all shop locations';

  @override
  String get customerViewAll => 'View all';

  @override
  String get productCreatedSuccess => 'Product created successfully';

  @override
  String get productUpdatedSuccess => 'Product updated successfully';

  @override
  String get productSaveBlocked =>
      'Save was blocked. Check the database policies for products.';

  @override
  String productSaveFailed(String error) {
    return 'Save failed: $error';
  }

  @override
  String get productUploadProgress =>
      'Uploading image… this can take up to 45 seconds.';

  @override
  String get productDescriptionHint => 'Describe your product';

  @override
  String get productVisibleToCustomers => 'Visible to customers';

  @override
  String get productRequiredName => 'Product name';

  @override
  String get offerTitleHint => 'e.g., 20% Off All Items';

  @override
  String get offerTitleRequired => 'Title';

  @override
  String get offerDiscountHint => 'e.g., 20% OFF';

  @override
  String get offerTermsHint => 'Terms and conditions...';

  @override
  String get offerCreatedSuccess => 'Offer created successfully';

  @override
  String get offerUpdatedSuccess => 'Offer updated successfully';

  @override
  String offerFailure(String error) {
    return 'Offer save failed: $error';
  }

  @override
  String get productNameHint => 'e.g., Blue T-Shirt';

  @override
  String get enquiryCustomerTitle => 'Customer enquiry';

  @override
  String get shopOwner => 'shop owner';

  @override
  String enquiryToShopOwner(String recipient) {
    return 'To $recipient';
  }

  @override
  String enquiryForRecipient(String recipient) {
    return 'For $recipient';
  }

  @override
  String get enquiryReplied => 'Replied';

  @override
  String get enquiryNeedsReply => 'Needs reply';

  @override
  String get enquiryShopReplied => 'Shop replied';

  @override
  String get enquiryAwaitingReply => 'Awaiting reply';

  @override
  String get enquiryReceived => 'Received';

  @override
  String get enquirySentStatus => 'Sent';

  @override
  String enquiryProductPrefix(String product) {
    return 'Product: $product';
  }

  @override
  String offerValidUntilDate(String date) {
    return 'Valid until $date';
  }

  @override
  String get productAvailabilityLabel => 'Available';

  @override
  String get supportAskJoe => 'Ask Joe';

  @override
  String get locationNearbyMap => 'Nearby Map';

  @override
  String customerLoadFailure(String error) {
    return 'Failed to load data: $error';
  }

  @override
  String get customerNearbyShops => 'Nearby shops';

  @override
  String get customerNoNearbyShops => 'No nearby shops yet';

  @override
  String get customerNearbyShopsHelp =>
      'Allow location access to find shops around you.';

  @override
  String get customerLatestProducts => 'Latest products';

  @override
  String get customerNoProducts => 'No products listed yet';

  @override
  String get customerLatestProductsHelp =>
      'Latest items from local stores will appear here.';

  @override
  String get customerActiveOffers => 'Active offers';

  @override
  String get customerNoActiveOffers => 'No active offers right now';

  @override
  String get customerOffersHelp =>
      'Check back soon for deals from nearby shops.';

  @override
  String get productNameLabel => 'Product Name';

  @override
  String get productDescriptionLabel => 'Description';

  @override
  String get productPriceLabel => 'Price';

  @override
  String get productUpdate => 'Update Product';

  @override
  String get productAdd => 'Add Product';

  @override
  String get offerTitleLabel => 'Offer Title';

  @override
  String get offerDiscountLabel => 'Discount';

  @override
  String get offerDescriptionOptional => 'Description (optional)';

  @override
  String get offerUpdate => 'Update Offer';

  @override
  String get offerAddAction => 'Add Offer';

  @override
  String get shopNameLabel => 'Shop Name';

  @override
  String get shopDescriptionLabel => 'Description';

  @override
  String get shopAddressLabel => 'Address';

  @override
  String get shopContactLabel => 'Contact Number';

  @override
  String get shopCreateAction => 'Create Shop';

  @override
  String get shopUpdateAction => 'Update Shop';

  @override
  String get shopRemovePhoto => 'Remove photo';

  @override
  String shopImageReadFailure(String error) {
    return 'Could not open or read that image: $error';
  }

  @override
  String get analyticsRefresh => 'Refresh analytics';

  @override
  String get analyticsFailed => 'Failed to load analytics';

  @override
  String get analyticsNoActivity => 'No activity yet';

  @override
  String get analyticsNoActivityHelp =>
      'Views appear here when customers open your shop.';

  @override
  String get analyticsShopViews => 'Shop views';

  @override
  String get analyticsProductViews => 'Product views';

  @override
  String get analyticsOfferClicks => 'Offer clicks';

  @override
  String get analyticsShopViews7Days => 'Shop views, last 7 days';

  @override
  String get analyticsTopProducts => 'Top products';

  @override
  String get analyticsCustomerActions => 'What customers do';

  @override
  String get analyticsOther => 'Other';

  @override
  String get analyticsBusiestHours => 'Busiest hours';

  @override
  String analyticsViewsOn(String date) {
    return 'Views on $date';
  }

  @override
  String analyticsViewsAt(String hour) {
    return 'Views at $hour:00';
  }

  @override
  String get analyticsLoading => 'Loading analytics...';

  @override
  String get analyticsDemoBanner => 'Demo data — sample activity for preview';

  @override
  String get analyticsRetry => 'Retry';

  @override
  String get analyticsEnquiryRate => 'Enquiry rate';

  @override
  String get analyticsNoViews => 'No views yet';

  @override
  String analyticsEnquiriesOfViews(String enquiries, String views) {
    return '$enquiries enquiries / $views shop views';
  }

  @override
  String get analyticsTapDay => 'Tap a day to see events';

  @override
  String get analyticsTapProduct => 'Tap a product to see its views';

  @override
  String get analyticsTapSlice => 'Tap a slice to see events of that type';

  @override
  String get analyticsTapHour => 'Tap an hour to see events at that time';

  @override
  String get analyticsOfferViews => 'Offer views';

  @override
  String get analyticsNoChartActivity =>
      'No activity yet. Views appear here when customers open your shop.';

  @override
  String get analyticsShopViewsCaption => 'Shop views';

  @override
  String get analyticsProductViewsCaption => 'Product views';

  @override
  String get analyticsEnquiriesCaption => 'Enquiries';

  @override
  String analyticsEventCount(String count) {
    return '$count events';
  }

  @override
  String get analyticsLatest100 => 'Showing the latest 100 events.';

  @override
  String get analyticsNoEventsSelected => 'No events for this selection.';

  @override
  String get mapZoomPrompt => 'Zoom in to see shops nearby.';

  @override
  String get mapNoShopsNearby => 'No shops in this area';

  @override
  String get mapPanZoomPrompt => 'Pan or zoom to find shops nearby.';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get commonViewAll => 'View all';

  @override
  String searchFailure(String error) {
    return 'Search failed: $error';
  }

  @override
  String get searchNoProducts => 'No products found';

  @override
  String get shopNoProductsYet => 'No products yet';

  @override
  String get shopNoProductsHelp =>
      'Products will appear here when the vendor adds them.';

  @override
  String get shopNoOffers => 'No offers available';

  @override
  String get shopNoOffersHelp => 'Check back soon for deals from this shop.';

  @override
  String get navHelp => 'Help';

  @override
  String get authLogin => 'Log in';

  @override
  String get authSignInFailure => 'Sign in failed. Please try again.';

  @override
  String get authNetworkFailure =>
      'Unable to sign in. Check your internet connection.';

  @override
  String get authRegisterFailure => 'Registration failed. Please try again.';

  @override
  String get authRegisterNetworkFailure =>
      'Registration failed. Check your connection and try again.';

  @override
  String get authResetFailure =>
      'Could not send reset email. Please try again.';

  @override
  String get authSignOutFailure => 'Could not sign out. Please try again.';

  @override
  String get authIncorrectCredentials => 'Incorrect email or password.';

  @override
  String get authVerifyBeforeSignIn =>
      'Please verify your email address before signing in.';

  @override
  String get authAccountExists => 'An account with this email already exists.';

  @override
  String get authTooManyAttempts =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get authUnknownFailure => 'Something went wrong. Please try again.';

  @override
  String validationRequired(String field) {
    return '$field is required';
  }

  @override
  String get validationEmailRequired => 'Email is required';

  @override
  String get validationEmailInvalid => 'Enter a valid email address';

  @override
  String get validationPhoneRequired => 'Phone number is required';

  @override
  String get validationPhoneInvalid => 'Enter a valid phone number';

  @override
  String get validationPasswordRequired => 'Password is required';

  @override
  String validationPasswordMin(String count) {
    return 'Password must be at least $count characters';
  }

  @override
  String get validationConfirmPassword => 'Please confirm your password';

  @override
  String get validationPasswordMismatch => 'Passwords do not match';

  @override
  String get validationPriceRequired => 'Price is required';

  @override
  String get validationPriceInvalid => 'Enter a valid positive price';

  @override
  String get validationMessageRequired => 'Message is required';

  @override
  String validationEnquiryMin(String count) {
    return 'Enter at least $count characters so the shop knows what you need.';
  }

  @override
  String get validationReplyRequired => 'Reply is required';

  @override
  String validationReplyMin(String count) {
    return 'Reply must be at least $count character.';
  }

  @override
  String validationMaxChars(String count) {
    return 'Keep it under $count characters.';
  }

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
  String get enquiriesMyTitle => 'My enquiries';

  @override
  String get enquiriesPleaseSignIn => 'Please sign in to view your enquiries.';

  @override
  String get enquiriesCouldNotLoad => 'Could not load enquiries';

  @override
  String get enquiriesTryAgain => 'Try again';

  @override
  String get enquiriesNew => 'New';

  @override
  String get enquiriesYourConversations => 'Your conversations';

  @override
  String get enquiriesCustomerEmptySubtitle =>
      'Ask a local shop about a product, price, or availability.';

  @override
  String enquiriesCustomerCount(String count) {
    return '$count conversations with local shops';
  }

  @override
  String get enquiriesNoneYet => 'No enquiries yet';

  @override
  String get enquiriesStartConversation =>
      'Start a conversation with a shop. Your messages and replies will appear here.';

  @override
  String get enquiriesFindShop => 'Find a shop';

  @override
  String get enquiriesNothingFiltered => 'Nothing in this filter';

  @override
  String get enquiriesChooseFilter =>
      'Choose another filter to see your conversations.';

  @override
  String get enquiriesAll => 'All';

  @override
  String get enquiriesWaiting => 'Waiting';

  @override
  String get enquiriesNeedsReply => 'Needs reply';

  @override
  String get enquiriesReplied => 'Replied';

  @override
  String get enquiriesVendorTitle => 'Enquiries';

  @override
  String get enquiriesCustomerConversations => 'Customer conversations';

  @override
  String get enquiriesVendorEmptySubtitle =>
      'Customer questions about your shop and products will appear here.';

  @override
  String enquiriesWaitingForReply(String count) {
    return '$count waiting for your reply';
  }

  @override
  String get enquiriesNoCustomerYet => 'No customer enquiries yet';

  @override
  String get enquiriesCustomerStart =>
      'When a customer contacts your shop, the conversation will show up here.';

  @override
  String get enquiriesNoConversationsFiltered =>
      'No conversations in this filter';

  @override
  String get enquiriesChooseCustomerFilter =>
      'Choose another filter to see customer messages.';

  @override
  String get threadReplySent => 'Reply sent';

  @override
  String get threadMessageSent => 'Message sent';

  @override
  String threadSendFailed(String error) {
    return 'Failed to send message: $error';
  }

  @override
  String get threadTitleFallback => 'Enquiry';

  @override
  String get threadReplied => 'Replied';

  @override
  String get threadOpen => 'Open';

  @override
  String get threadLoadFailed => 'Error loading replies';

  @override
  String get threadReplyHint => 'Reply to customer...';

  @override
  String get threadMessageHint => 'Message the shop...';

  @override
  String get threadCustomer => 'Customer';

  @override
  String get threadYou => 'You';

  @override
  String get threadShopOwner => 'Shop owner';

  @override
  String threadAboutProduct(String productName) {
    return 'About: $productName';
  }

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
  String get vendorLoadingShop => 'Loading shop...';

  @override
  String get vendorNoShop => 'No shop yet';

  @override
  String get vendorCreateShopFirst =>
      'Create a shop first to start adding products.';

  @override
  String get vendorCreateShopFirstOffers =>
      'Create a shop first to start adding offers.';

  @override
  String productDeletePrompt(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String productDeleteFailed(String error) {
    return 'Failed to delete product: $error';
  }

  @override
  String productAvailableNow(String name) {
    return '$name is now available';
  }

  @override
  String productUnavailableNow(String name) {
    return '$name is now unavailable';
  }

  @override
  String productAvailabilityFailed(String error) {
    return 'Failed to update availability: $error';
  }

  @override
  String offerDeletePrompt(String title) {
    return 'Are you sure you want to delete $title?';
  }

  @override
  String offerDeleteFailed(String error) {
    return 'Failed to delete offer: $error';
  }

  @override
  String get offerErrorLoading => 'Error loading offers';

  @override
  String get offerNoItems => 'No offers yet';

  @override
  String get offerAttractCustomers =>
      'Add your first offer to attract customers.';

  @override
  String get productErrorLoading => 'Error loading products';

  @override
  String get productNoItems => 'No products yet';

  @override
  String get productStartSelling => 'Add your first product to start selling.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get vendorAddProduct => 'Add product';

  @override
  String get vendorDelete => 'Delete';

  @override
  String get vendorCancel => 'Cancel';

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
  String get supportVoiceStart => 'Start voice input';

  @override
  String get supportVoiceStop => 'Stop voice input';

  @override
  String get supportVoiceListening => 'Listening… speak your question';

  @override
  String get supportVoicePreparing => 'Preparing voice recognition…';

  @override
  String get supportVoiceUnavailable =>
      'Voice input is unavailable. Check microphone and speech recognition permissions.';

  @override
  String get supportVoiceLocaleUnavailable =>
      'This language is not available for voice input on this device.';

  @override
  String get supportVoiceReply => 'Read answer aloud';

  @override
  String get supportVoicePlaybackUnavailable =>
      'Spoken replies are unavailable on this device.';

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
  String get commonBack => 'Back';

  @override
  String get commonOpen => 'Open';

  @override
  String get commonClosed => 'Closed';

  @override
  String get shopOpenMapsButton => 'Open in Maps';

  @override
  String get productInStock => 'In stock';

  @override
  String get productOutOfStock => 'Out of stock';

  @override
  String get commonDescription => 'Description';

  @override
  String get shopDetails => 'Shop details';

  @override
  String commonContactNumber(String number) {
    return 'Contact: $number';
  }

  @override
  String get productEnquireButton => 'Enquire about this product';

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
