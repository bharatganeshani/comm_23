// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get navHome => 'होम';

  @override
  String get navSearch => 'खोजें';

  @override
  String get navEnquiries => 'पूछताछ';

  @override
  String get navAnalytics => 'विश्लेषण';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get navMap => 'नक्शा';

  @override
  String get navCatalogue => 'कैटलॉग';

  @override
  String get navShop => 'दुकान';

  @override
  String get productItems => 'उत्पाद';

  @override
  String get offerEdit => 'ऑफ़र संपादित करें';

  @override
  String get commonChange => 'बदलें';

  @override
  String get shopAddPhotos => 'दुकान की तस्वीरें जोड़ें';

  @override
  String get shopMapLocationVisible => 'लोकेशन ग्राहक के नक्शे पर दिखेगी';

  @override
  String get shopMapLocationMissing =>
      'ग्राहक के नक्शे पर दिखने के लिए मैप पिन जोड़ें';

  @override
  String shopCurrentLocation(String coordinates) {
    return 'मौजूदा लोकेशन ($coordinates)';
  }

  @override
  String get shopCoordinatesCaptured =>
      'निर्देशांक मिल गए। ग्राहकों को दिखाने के लिए सड़क का पता जोड़ें।';

  @override
  String get shopLocationAdded => 'दुकान में लोकेशन जोड़ दी गई।';

  @override
  String get shopLocationTimeout =>
      'लोकेशन मिलने में समय लगा। ब्राउज़र या डिवाइस में लोकेशन की अनुमति दें और फिर कोशिश करें।';

  @override
  String get shopTurnOnLocation => 'लोकेशन सेवा चालू करके फिर कोशिश करें।';

  @override
  String get shopLocationUnavailable =>
      'लोकेशन नहीं मिली। ब्राउज़र या डिवाइस में अनुमति दें। वेब पर localhost या HTTPS का उपयोग करें।';

  @override
  String get shopLocationBlocked =>
      'लोकेशन की अनुमति बंद है। इसे ब्राउज़र या सिस्टम सेटिंग में चालू करें।';

  @override
  String get shopLocationDenied => 'लोकेशन की अनुमति नहीं मिली।';

  @override
  String get commonNetworkRetry => 'इंटरनेट कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get commonOperationFailed =>
      'यह काम पूरा नहीं हो सका। फिर कोशिश करें।';

  @override
  String get shopCreatedSuccess => 'दुकान बन गई';

  @override
  String get shopUpdatedSuccess => 'दुकान अपडेट हो गई';

  @override
  String get shopSaveBlocked => 'सेव नहीं हुआ। दुकानों के डेटाबेस नियम जाँचें।';

  @override
  String shopSaveFailed(String error) {
    return 'सेव विफल हुआ: $error';
  }

  @override
  String get shopPreviewLabel => 'आपकी दुकान का कार्ड';

  @override
  String shopPhotosAdded(String count) {
    return 'दुकान की $count तस्वीरें जोड़ी गईं';
  }

  @override
  String get shopGettingLocation => 'लोकेशन मिल रही है...';

  @override
  String get shopUseMyLocation => 'मेरी लोकेशन लें';

  @override
  String get shopDescriptionHint => 'ग्राहकों को अपनी दुकान के बारे में बताएँ';

  @override
  String get shopAddressHint => '123 मुख्य सड़क, शहर';

  @override
  String get shopAddressInstruction =>
      'सेव करने पर हम दुकान को नक्शे पर ढूँढेंगे। सही लोकेशन के लिए पूरा सड़क पता दें।';

  @override
  String get shopNameHint => 'मेरी दुकान';

  @override
  String get shopCategoryLabel => 'श्रेणी';

  @override
  String get categoryAll => 'सभी';

  @override
  String get categoryStationery => 'स्टेशनरी';

  @override
  String get categoryClothing => 'कपड़े';

  @override
  String get categoryFootwear => 'जूते-चप्पल';

  @override
  String get categoryElectronics => 'इलेक्ट्रॉनिक्स';

  @override
  String get categoryGrocery => 'किराना';

  @override
  String get categoryFood => 'खाना';

  @override
  String get categoryPharmacy => 'दवा की दुकान';

  @override
  String get categorySalon => 'सैलून';

  @override
  String get categoryOther => 'अन्य';

  @override
  String customerGreeting(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get customerIntro =>
      'अपने आस-पास भरोसेमंद दुकानें, उत्पाद और ऑफ़र खोजें।';

  @override
  String get customerExplore => 'देखें';

  @override
  String get customerLocationDenied =>
      'लोकेशन की अनुमति नहीं मिली। दूरी के बिना सभी दुकानें दिख रही हैं।';

  @override
  String get customerNoNearbyHelp =>
      'विक्रेता जुड़ेंगे तो स्थानीय दुकानें यहाँ दिखेंगी।';

  @override
  String get customerNoNearbyFound => 'आस-पास कोई दुकान नहीं मिली';

  @override
  String get customerLocationUnavailable => 'लोकेशन नहीं मिल सकी';

  @override
  String get customerShowAllLocations => 'दुकानों की सभी लोकेशन दिखाएँ';

  @override
  String get customerViewAll => 'सभी देखें';

  @override
  String get productCreatedSuccess => 'उत्पाद बन गया';

  @override
  String get productUpdatedSuccess => 'उत्पाद अपडेट हो गया';

  @override
  String get productSaveBlocked =>
      'सेव नहीं हुआ। उत्पादों के डेटाबेस नियम जाँचें।';

  @override
  String productSaveFailed(String error) {
    return 'सेव विफल हुआ: $error';
  }

  @override
  String get productUploadProgress =>
      'तस्वीर अपलोड हो रही है… इसमें 45 सेकंड तक लग सकते हैं।';

  @override
  String get productDescriptionHint => 'अपने उत्पाद का विवरण दें';

  @override
  String get productVisibleToCustomers => 'ग्राहकों को दिखाएँ';

  @override
  String get productRequiredName => 'उत्पाद का नाम';

  @override
  String get offerTitleHint => 'जैसे, सभी सामान पर 20% छूट';

  @override
  String get offerTitleRequired => 'शीर्षक';

  @override
  String get offerDiscountHint => 'जैसे, 20% छूट';

  @override
  String get offerTermsHint => 'नियम और शर्तें...';

  @override
  String get offerCreatedSuccess => 'ऑफ़र बन गया';

  @override
  String get offerUpdatedSuccess => 'ऑफ़र अपडेट हो गया';

  @override
  String offerFailure(String error) {
    return 'ऑफ़र सेव नहीं हुआ: $error';
  }

  @override
  String get productNameHint => 'जैसे, नीली टी-शर्ट';

  @override
  String get enquiryCustomerTitle => 'ग्राहक की पूछताछ';

  @override
  String get shopOwner => 'दुकान के मालिक';

  @override
  String enquiryToShopOwner(String recipient) {
    return '$recipient को';
  }

  @override
  String enquiryForRecipient(String recipient) {
    return '$recipient के लिए';
  }

  @override
  String get enquiryReplied => 'जवाब दिया';

  @override
  String get enquiryNeedsReply => 'जवाब देना बाकी';

  @override
  String get enquiryShopReplied => 'दुकान ने जवाब दिया';

  @override
  String get enquiryAwaitingReply => 'जवाब का इंतज़ार';

  @override
  String get enquiryReceived => 'मिला';

  @override
  String get enquirySentStatus => 'भेजा';

  @override
  String enquiryProductPrefix(String product) {
    return 'उत्पाद: $product';
  }

  @override
  String offerValidUntilDate(String date) {
    return '$date तक मान्य';
  }

  @override
  String get productAvailabilityLabel => 'उपलब्ध';

  @override
  String get supportAskJoe => 'जो से पूछें';

  @override
  String get locationNearbyMap => 'आस-पास का नक्शा';

  @override
  String customerLoadFailure(String error) {
    return 'डेटा लोड नहीं हो सका: $error';
  }

  @override
  String get customerNearbyShops => 'आस-पास की दुकानें';

  @override
  String get customerNoNearbyShops => 'अभी आस-पास कोई दुकान नहीं है';

  @override
  String get customerNearbyShopsHelp =>
      'अपने आस-पास की दुकानें खोजने के लिए लोकेशन की अनुमति दें।';

  @override
  String get customerLatestProducts => 'नए उत्पाद';

  @override
  String get customerNoProducts => 'अभी कोई उत्पाद सूचीबद्ध नहीं है';

  @override
  String get customerLatestProductsHelp =>
      'स्थानीय दुकानों के नए सामान यहाँ दिखेंगे।';

  @override
  String get customerActiveOffers => 'चालू ऑफ़र';

  @override
  String get customerNoActiveOffers => 'अभी कोई चालू ऑफ़र नहीं है';

  @override
  String get customerOffersHelp =>
      'आस-पास की दुकानों के ऑफ़र देखने के लिए बाद में आएँ।';

  @override
  String get productNameLabel => 'उत्पाद का नाम';

  @override
  String get productDescriptionLabel => 'विवरण';

  @override
  String get productPriceLabel => 'कीमत';

  @override
  String get productUpdate => 'उत्पाद अपडेट करें';

  @override
  String get productAdd => 'उत्पाद जोड़ें';

  @override
  String get offerTitleLabel => 'ऑफ़र का शीर्षक';

  @override
  String get offerDiscountLabel => 'छूट';

  @override
  String get offerDescriptionOptional => 'विवरण (वैकल्पिक)';

  @override
  String get offerUpdate => 'ऑफ़र अपडेट करें';

  @override
  String get offerAddAction => 'ऑफ़र जोड़ें';

  @override
  String get shopNameLabel => 'दुकान का नाम';

  @override
  String get shopDescriptionLabel => 'विवरण';

  @override
  String get shopAddressLabel => 'पता';

  @override
  String get shopContactLabel => 'संपर्क नंबर';

  @override
  String get shopCreateAction => 'दुकान बनाएँ';

  @override
  String get shopUpdateAction => 'दुकान अपडेट करें';

  @override
  String get shopRemovePhoto => 'तस्वीर हटाएँ';

  @override
  String shopImageReadFailure(String error) {
    return 'तस्वीर खोल या पढ़ नहीं सके: $error';
  }

  @override
  String get analyticsRefresh => 'विश्लेषण रीफ़्रेश करें';

  @override
  String get analyticsFailed => 'आँकड़े लोड नहीं हो सके';

  @override
  String get analyticsNoActivity => 'अभी कोई गतिविधि नहीं';

  @override
  String get analyticsNoActivityHelp =>
      'ग्राहक आपकी दुकान खोलेंगे तो व्यू यहाँ दिखेंगे।';

  @override
  String get analyticsShopViews => 'दुकान के व्यू';

  @override
  String get analyticsProductViews => 'उत्पाद के व्यू';

  @override
  String get analyticsOfferClicks => 'ऑफ़र पर क्लिक';

  @override
  String get analyticsShopViews7Days => 'पिछले 7 दिनों में दुकान के व्यू';

  @override
  String get analyticsTopProducts => 'लोकप्रिय उत्पाद';

  @override
  String get analyticsCustomerActions => 'ग्राहक क्या करते हैं';

  @override
  String get analyticsOther => 'अन्य';

  @override
  String get analyticsBusiestHours => 'सबसे व्यस्त घंटे';

  @override
  String analyticsViewsOn(String date) {
    return '$date को व्यू';
  }

  @override
  String analyticsViewsAt(String hour) {
    return '$hour:00 बजे व्यू';
  }

  @override
  String get analyticsLoading => 'आँकड़े लोड हो रहे हैं...';

  @override
  String get analyticsDemoBanner =>
      'डेमो डेटा — पूर्वावलोकन के लिए नमूना गतिविधि';

  @override
  String get analyticsRetry => 'फिर कोशिश करें';

  @override
  String get analyticsEnquiryRate => 'पूछताछ दर';

  @override
  String get analyticsNoViews => 'अभी कोई व्यू नहीं';

  @override
  String analyticsEnquiriesOfViews(String enquiries, String views) {
    return '$enquiries पूछताछ / दुकान के $views व्यू';
  }

  @override
  String get analyticsTapDay => 'इवेंट देखने के लिए दिन चुनें';

  @override
  String get analyticsTapProduct => 'उत्पाद के व्यू देखने के लिए चुनें';

  @override
  String get analyticsTapSlice =>
      'उस प्रकार के इवेंट देखने के लिए हिस्सा चुनें';

  @override
  String get analyticsTapHour => 'उस समय के इवेंट देखने के लिए घंटा चुनें';

  @override
  String get analyticsOfferViews => 'ऑफ़र के व्यू';

  @override
  String get analyticsNoChartActivity =>
      'अभी कोई गतिविधि नहीं। ग्राहक आपकी दुकान खोलेंगे तो व्यू यहाँ दिखेंगे।';

  @override
  String get analyticsShopViewsCaption => 'दुकान के व्यू';

  @override
  String get analyticsProductViewsCaption => 'उत्पाद के व्यू';

  @override
  String get analyticsEnquiriesCaption => 'पूछताछ';

  @override
  String analyticsEventCount(String count) {
    return '$count इवेंट';
  }

  @override
  String get analyticsLatest100 => 'नवीनतम 100 इवेंट दिखाए जा रहे हैं।';

  @override
  String get analyticsNoEventsSelected => 'इस चयन के लिए कोई इवेंट नहीं है।';

  @override
  String get mapZoomPrompt => 'आस-पास की दुकानें देखने के लिए ज़ूम करें।';

  @override
  String get mapNoShopsNearby => 'इस क्षेत्र में कोई दुकान नहीं है';

  @override
  String get mapPanZoomPrompt =>
      'आस-पास की दुकानें खोजने के लिए नक्शा खिसकाएँ या ज़ूम करें।';

  @override
  String get commonTryAgain => 'फिर कोशिश करें';

  @override
  String get commonViewAll => 'सभी देखें';

  @override
  String searchFailure(String error) {
    return 'खोज विफल हुई: $error';
  }

  @override
  String get searchNoProducts => 'कोई उत्पाद नहीं मिला';

  @override
  String get shopNoProductsYet => 'अभी कोई उत्पाद नहीं है';

  @override
  String get shopNoProductsHelp =>
      'विक्रेता उत्पाद जोड़ेंगे तो वे यहाँ दिखेंगे।';

  @override
  String get shopNoOffers => 'कोई ऑफ़र उपलब्ध नहीं है';

  @override
  String get shopNoOffersHelp => 'इस दुकान के ऑफ़र देखने के लिए बाद में आएँ।';

  @override
  String get navHelp => 'सहायता';

  @override
  String get authLogin => 'लॉग इन';

  @override
  String get authSignInFailure => 'साइन इन नहीं हुआ। फिर कोशिश करें।';

  @override
  String get authNetworkFailure =>
      'साइन इन नहीं हो सका। इंटरनेट कनेक्शन जाँचें।';

  @override
  String get authRegisterFailure => 'रजिस्ट्रेशन नहीं हुआ। फिर कोशिश करें।';

  @override
  String get authRegisterNetworkFailure =>
      'रजिस्ट्रेशन नहीं हुआ। कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get authResetFailure =>
      'पासवर्ड रीसेट ईमेल नहीं भेज सके। फिर कोशिश करें।';

  @override
  String get authSignOutFailure => 'साइन आउट नहीं हो सका। फिर कोशिश करें।';

  @override
  String get authIncorrectCredentials => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get authVerifyBeforeSignIn =>
      'साइन इन करने से पहले अपना ईमेल सत्यापित करें।';

  @override
  String get authAccountExists => 'इस ईमेल से एक खाता पहले से है।';

  @override
  String get authTooManyAttempts =>
      'बहुत प्रयास हुए। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get authUnknownFailure => 'कुछ गड़बड़ हुई। फिर कोशिश करें।';

  @override
  String validationRequired(String field) {
    return '$field ज़रूरी है';
  }

  @override
  String get validationEmailRequired => 'ईमेल ज़रूरी है';

  @override
  String get validationEmailInvalid => 'मान्य ईमेल पता डालें';

  @override
  String get validationPhoneRequired => 'फ़ोन नंबर ज़रूरी है';

  @override
  String get validationPhoneInvalid => 'मान्य फ़ोन नंबर डालें';

  @override
  String get validationPasswordRequired => 'पासवर्ड ज़रूरी है';

  @override
  String validationPasswordMin(String count) {
    return 'पासवर्ड में कम से कम $count अक्षर होने चाहिए';
  }

  @override
  String get validationConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get validationPasswordMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get validationPriceRequired => 'कीमत ज़रूरी है';

  @override
  String get validationPriceInvalid => 'मान्य धनात्मक कीमत डालें';

  @override
  String get validationMessageRequired => 'संदेश ज़रूरी है';

  @override
  String validationEnquiryMin(String count) {
    return 'कम से कम $count अक्षर लिखें ताकि दुकान आपकी ज़रूरत समझ सके।';
  }

  @override
  String get validationReplyRequired => 'जवाब ज़रूरी है';

  @override
  String validationReplyMin(String count) {
    return 'जवाब में कम से कम $count अक्षर होने चाहिए।';
  }

  @override
  String validationMaxChars(String count) {
    return '$count अक्षरों से कम रखें।';
  }

  @override
  String get authRegister => 'पंजीकरण';

  @override
  String get authEmail => 'ईमेल';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String get authConfirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get authForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get authSignIn => 'साइन इन';

  @override
  String get authSignOut => 'साइन आउट';

  @override
  String get authCreateAccount => 'खाता बनाएँ';

  @override
  String get authChooseRole => 'अपनी भूमिका चुनें';

  @override
  String get authCustomer => 'ग्राहक';

  @override
  String get authVendor => 'विक्रेता';

  @override
  String get authName => 'नाम';

  @override
  String get authPhone => 'फ़ोन नंबर';

  @override
  String get authWelcomeBack => 'वापस स्वागत है';

  @override
  String get authLoginSubtitle =>
      'Shopspot मार्केटप्लेस पर आगे बढ़ने के लिए साइन इन करें।';

  @override
  String get authRegisterSubtitle =>
      'ग्राहक या स्थानीय विक्रेता के रूप में Shopspot से जुड़ें।';

  @override
  String get authCreateYourAccount => 'अपना खाता बनाएँ';

  @override
  String get authDontHaveAccount => 'खाता नहीं है? ';

  @override
  String get authVerifyEmail => 'अपना ईमेल सत्यापित करें';

  @override
  String authVerifyEmailBody(String email) {
    return 'हमने $email पर सत्यापन लिंक भेजा है। ईमेल सत्यापित करें और फिर साइन इन करें।';
  }

  @override
  String get authOk => 'ठीक है';

  @override
  String get authResetLinkSent => 'रीसेट लिंक भेज दिया गया';

  @override
  String authResetInstructions(String email) {
    return 'पासवर्ड रीसेट करने के निर्देशों के लिए $email देखें।';
  }

  @override
  String get authResetPassword => 'पासवर्ड रीसेट करें';

  @override
  String get authResetSubtitle =>
      'अपने खाते का ईमेल दर्ज करें, हम रीसेट लिंक भेजेंगे।';

  @override
  String get authEmailExample => 'you@example.com';

  @override
  String get authEnterPassword => 'अपना पासवर्ड दर्ज करें';

  @override
  String get authFullNameExample => 'एलेक्स जॉनसन';

  @override
  String get authPhoneExample => '+91 98765 43210';

  @override
  String get authAtLeast6 => 'कम से कम 6 अक्षर';

  @override
  String get authReenterPassword => 'अपना पासवर्ड फिर से दर्ज करें';

  @override
  String get authSendResetLink => 'रीसेट लिंक भेजें';

  @override
  String get authBackToSignIn => 'साइन इन पर वापस जाएँ';

  @override
  String get authFullName => 'पूरा नाम';

  @override
  String authCreateRoleAccount(String role) {
    return '$role खाता बनाएँ';
  }

  @override
  String get authDiscoverRole => 'स्थानीय दुकानें, उत्पाद और ऑफ़र खोजें';

  @override
  String get authManageRole => 'अपनी दुकान, उत्पाद और विश्लेषण प्रबंधित करें';

  @override
  String get mapShopsNearby => 'आस-पास की दुकानें';

  @override
  String get mapShopsNearYou => 'आपके पास की दुकानें';

  @override
  String get mapSearchAddress => 'पता या क्षेत्र खोजें...';

  @override
  String get mapCenterOnMe => 'मेरी जगह पर केंद्रित करें';

  @override
  String get mapShowAll => 'सभी दुकानों की जगहें दिखाएँ';

  @override
  String get mapNoLocation => 'मेल खाती जगह नहीं मिली।';

  @override
  String mapSearchFailed(String error) {
    return 'खोज विफल: $error';
  }

  @override
  String get mapOpenMaps => 'नक्शे में खोलें';

  @override
  String get mapViewDetails => 'विवरण देखें';

  @override
  String get mapCall => 'कॉल करें';

  @override
  String get mapEnquire => 'पूछताछ करें';

  @override
  String get mapClose => 'बंद करें';

  @override
  String get mapAddressMissing => 'पता नहीं दिया गया';

  @override
  String get mapDistanceUnknown => 'दूरी अज्ञात';

  @override
  String get mapHoursUnknown => 'समय की जानकारी नहीं';

  @override
  String get mapMissingCoordinates =>
      'इन दुकानों के नक्शे के निर्देशांक अभी सेव नहीं हैं। विक्रेताओं से दुकान की जगह सेव करने को कहें।';

  @override
  String get mapNoListings =>
      'अभी कोई सक्रिय दुकान सूची नहीं है। दिखने के लिए विक्रेता खाते में दुकान प्रोफ़ाइल सेव होनी चाहिए।';

  @override
  String get mapNoMatches => 'इस खोज या श्रेणी से कोई दुकान मेल नहीं खाती।';

  @override
  String get mapSomeMissingLocations =>
      'कुछ दुकानों को यहाँ दिखने के लिए नक्शे की जगह सेव करनी होगी।';

  @override
  String get mapLocationPrompt =>
      'डिफ़ॉल्ट क्षेत्र दिखाया जा रहा है। नक्शे को अपनी जगह पर केंद्रित करने के लिए लोकेशन की अनुमति दें।';

  @override
  String get mapLoadingNotice =>
      'नक्शा अभी लोड हो रहा है। इंटरनेट कनेक्शन जाँचें।';

  @override
  String get mapRefresh => 'दुकानों की जगहें रीफ़्रेश करें';

  @override
  String mapLoadFailure(String error) {
    return 'दुकानें लोड करना विफल रहा: $error';
  }

  @override
  String get listTab => 'सूची';

  @override
  String get listSearching => 'खोज जारी है...';

  @override
  String get listTryDifferent => 'कोई दूसरा खोज शब्द आज़माएँ।';

  @override
  String get offerActive => 'सक्रिय ऑफ़र';

  @override
  String get offerLoadFailed => 'ऑफ़र लोड नहीं हो सके';

  @override
  String get offerTryAgain => 'फिर कोशिश करें';

  @override
  String get offerNoneActive => 'अभी कोई सक्रिय ऑफ़र नहीं है';

  @override
  String get offerCheckBack =>
      'स्थानीय दुकानों के ऑफ़र के लिए बाद में फिर देखें।';

  @override
  String get listSearchShops => 'दुकानें खोजें';

  @override
  String get listSearchPlaceholder => 'दुकानें, उत्पाद या श्रेणियाँ खोजें...';

  @override
  String get listShops => 'दुकानें';

  @override
  String get listProducts => 'उत्पाद';

  @override
  String get listNearby => 'आस-पास';

  @override
  String get shopName => 'दुकान का नाम';

  @override
  String get shopCategory => 'श्रेणी';

  @override
  String get shopAddress => 'पता';

  @override
  String get shopContact => 'संपर्क';

  @override
  String get shopDescription => 'विवरण';

  @override
  String get shopOpenInMaps => 'नक्शे में खोलें';

  @override
  String get shopEnquire => 'पूछताछ करें';

  @override
  String get shopEdit => 'दुकान संपादित करें';

  @override
  String get shopCreate => 'दुकान बनाएँ';

  @override
  String get shopLooksGood => 'ठीक है';

  @override
  String get shopNoResults => 'कोई दुकान नहीं मिली';

  @override
  String get productName => 'उत्पाद का नाम';

  @override
  String get productPrice => 'कीमत';

  @override
  String get productDescription => 'विवरण';

  @override
  String get productAddImage => 'उत्पाद की तस्वीर जोड़ें';

  @override
  String get productImageSelected =>
      'तस्वीर चुनी गई। अपलोड करने के लिए सेव करें दबाएँ।';

  @override
  String get productEnquire => 'इस उत्पाद के बारे में पूछताछ करें';

  @override
  String get productEdit => 'उत्पाद संपादित करें';

  @override
  String get productDelete => 'उत्पाद हटाएँ';

  @override
  String get productDeleted => 'उत्पाद हटा दिया गया';

  @override
  String get productSave => 'सेव करें';

  @override
  String get offerTitle => 'ऑफ़र का शीर्षक';

  @override
  String get offerAdd => 'ऑफ़र जोड़ें';

  @override
  String get offerDelete => 'हटाएँ';

  @override
  String get offerDeleted => 'ऑफ़र हटा दिया गया';

  @override
  String get offerValidUntil => 'इस तारीख तक मान्य';

  @override
  String get enquiryNew => 'नई';

  @override
  String get enquirySend => 'पूछताछ भेजें';

  @override
  String get enquiryCancel => 'रद्द करें';

  @override
  String get enquiryHint => 'स्टॉक, कीमत या समय के बारे में पूछें';

  @override
  String enquirySent(String shopName) {
    return '$shopName को पूछताछ भेज दी गई।';
  }

  @override
  String get shopGeneric => 'दुकान';

  @override
  String enquiryFailed(String error) {
    return 'पूछताछ भेजना विफल रहा: $error';
  }

  @override
  String get enquiryReplySent => 'जवाब भेज दिया गया';

  @override
  String get enquiryMessageSent => 'संदेश भेज दिया गया';

  @override
  String get enquiryPleaseSignIn => 'पूछताछ देखने के लिए साइन इन करें।';

  @override
  String enquiryAtShop(String shopName) {
    return '$shopName के बारे में पूछताछ करें';
  }

  @override
  String enquiryAboutProduct(String productName) {
    return 'इसके बारे में: $productName';
  }

  @override
  String get enquiryGeneral => 'सामान्य पूछताछ';

  @override
  String get enquiriesMyTitle => 'मेरी पूछताछ';

  @override
  String get enquiriesPleaseSignIn => 'अपनी पूछताछ देखने के लिए साइन इन करें।';

  @override
  String get enquiriesCouldNotLoad => 'पूछताछ लोड नहीं हो सकी';

  @override
  String get enquiriesTryAgain => 'फिर कोशिश करें';

  @override
  String get enquiriesNew => 'नई';

  @override
  String get enquiriesYourConversations => 'आपकी बातचीत';

  @override
  String get enquiriesCustomerEmptySubtitle =>
      'उत्पाद, कीमत या उपलब्धता के बारे में स्थानीय दुकान से पूछें।';

  @override
  String enquiriesCustomerCount(String count) {
    return 'स्थानीय दुकानों से $count बातचीत';
  }

  @override
  String get enquiriesNoneYet => 'अभी कोई पूछताछ नहीं';

  @override
  String get enquiriesStartConversation =>
      'दुकान से बातचीत शुरू करें। आपके संदेश और जवाब यहाँ दिखेंगे।';

  @override
  String get enquiriesFindShop => 'दुकान खोजें';

  @override
  String get enquiriesNothingFiltered => 'इस फ़िल्टर में कुछ नहीं';

  @override
  String get enquiriesChooseFilter =>
      'अपनी बातचीत देखने के लिए दूसरा फ़िल्टर चुनें।';

  @override
  String get enquiriesAll => 'सभी';

  @override
  String get enquiriesWaiting => 'प्रतीक्षारत';

  @override
  String get enquiriesNeedsReply => 'जवाब देना है';

  @override
  String get enquiriesReplied => 'जवाब दिया';

  @override
  String get enquiriesVendorTitle => 'पूछताछ';

  @override
  String get enquiriesCustomerConversations => 'ग्राहक बातचीत';

  @override
  String get enquiriesVendorEmptySubtitle =>
      'आपकी दुकान और उत्पादों के बारे में ग्राहकों के सवाल यहाँ दिखेंगे।';

  @override
  String enquiriesWaitingForReply(String count) {
    return 'आपके जवाब के लिए $count प्रतीक्षा में';
  }

  @override
  String get enquiriesNoCustomerYet => 'अभी कोई ग्राहक पूछताछ नहीं';

  @override
  String get enquiriesCustomerStart =>
      'ग्राहक आपकी दुकान से संपर्क करेंगे तो बातचीत यहाँ दिखेगी।';

  @override
  String get enquiriesNoConversationsFiltered =>
      'इस फ़िल्टर में कोई बातचीत नहीं';

  @override
  String get enquiriesChooseCustomerFilter =>
      'ग्राहक संदेश देखने के लिए दूसरा फ़िल्टर चुनें।';

  @override
  String get threadReplySent => 'जवाब भेज दिया गया';

  @override
  String get threadMessageSent => 'संदेश भेज दिया गया';

  @override
  String threadSendFailed(String error) {
    return 'संदेश भेजना विफल रहा: $error';
  }

  @override
  String get threadTitleFallback => 'पूछताछ';

  @override
  String get threadReplied => 'जवाब दिया';

  @override
  String get threadOpen => 'खुला';

  @override
  String get threadLoadFailed => 'जवाब लोड करने में त्रुटि';

  @override
  String get threadReplyHint => 'ग्राहक को जवाब दें...';

  @override
  String get threadMessageHint => 'दुकान को संदेश भेजें...';

  @override
  String get threadCustomer => 'ग्राहक';

  @override
  String get threadYou => 'आप';

  @override
  String get threadShopOwner => 'दुकान मालिक';

  @override
  String threadAboutProduct(String productName) {
    return 'इसके बारे में: $productName';
  }

  @override
  String get vendorDashboard => 'डैशबोर्ड';

  @override
  String get vendorProducts => 'उत्पाद';

  @override
  String get vendorOffers => 'ऑफ़र';

  @override
  String get vendorHelp => 'सहायता';

  @override
  String get vendorEditShop => 'दुकान संपादित करें';

  @override
  String get vendorYourShop => 'आपकी दुकान';

  @override
  String vendorWelcome(String name) {
    return 'स्वागत है, $name';
  }

  @override
  String get vendorManageDescription =>
      'अपनी दुकान, उत्पाद, ऑफ़र और ग्राहक पूछताछ प्रबंधित करें।';

  @override
  String get vendorShopSummary => 'दुकान का सारांश';

  @override
  String get vendorNoProfile => 'अभी दुकान प्रोफ़ाइल नहीं है';

  @override
  String get vendorSetupStorefront =>
      'उत्पाद सूचीबद्ध करने के लिए दुकान का विवरण सेट करें।';

  @override
  String get vendorCreateShop => 'अपनी दुकान बनाएँ';

  @override
  String get vendorLoadingShop => 'दुकान लोड हो रही है...';

  @override
  String get vendorNoShop => 'अभी दुकान नहीं है';

  @override
  String get vendorCreateShopFirst => 'उत्पाद जोड़ने के लिए पहले दुकान बनाएँ।';

  @override
  String get vendorCreateShopFirstOffers =>
      'ऑफ़र जोड़ने के लिए पहले दुकान बनाएँ।';

  @override
  String productDeletePrompt(String name) {
    return 'क्या आप $name हटाना चाहते हैं?';
  }

  @override
  String productDeleteFailed(String error) {
    return 'उत्पाद हटाना विफल रहा: $error';
  }

  @override
  String productAvailableNow(String name) {
    return '$name अब उपलब्ध है';
  }

  @override
  String productUnavailableNow(String name) {
    return '$name अब उपलब्ध नहीं है';
  }

  @override
  String productAvailabilityFailed(String error) {
    return 'उपलब्धता अपडेट करना विफल रहा: $error';
  }

  @override
  String offerDeletePrompt(String title) {
    return 'क्या आप $title हटाना चाहते हैं?';
  }

  @override
  String offerDeleteFailed(String error) {
    return 'ऑफ़र हटाना विफल रहा: $error';
  }

  @override
  String get offerErrorLoading => 'ऑफ़र लोड करने में त्रुटि';

  @override
  String get offerNoItems => 'अभी कोई ऑफ़र नहीं';

  @override
  String get offerAttractCustomers =>
      'ग्राहकों को आकर्षित करने के लिए अपना पहला ऑफ़र जोड़ें।';

  @override
  String get productErrorLoading => 'उत्पाद लोड करने में त्रुटि';

  @override
  String get productNoItems => 'अभी कोई उत्पाद नहीं';

  @override
  String get productStartSelling =>
      'बेचना शुरू करने के लिए अपना पहला उत्पाद जोड़ें।';

  @override
  String get commonRetry => 'फिर कोशिश करें';

  @override
  String get vendorAddProduct => 'उत्पाद जोड़ें';

  @override
  String get vendorDelete => 'हटाएँ';

  @override
  String get vendorCancel => 'रद्द करें';

  @override
  String get analyticsRefreshShort => 'रीफ़्रेश';

  @override
  String get analyticsTitle => 'विश्लेषण';

  @override
  String get profileSignOutPrompt => 'साइन आउट करें?';

  @override
  String get profileSignOut => 'साइन आउट';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get profileConfirmSignOut =>
      'अपने खाते का उपयोग करने के लिए फिर से साइन इन कर सकते हैं।';

  @override
  String get profileYourProfile => 'आपकी प्रोफ़ाइल';

  @override
  String get profileAccountPreferences => 'आपके खाते का विवरण और प्राथमिकताएँ।';

  @override
  String get profileContactDetails => 'संपर्क विवरण';

  @override
  String get profileInformationLinked => 'आपके खाते से जुड़ी जानकारी।';

  @override
  String get profileEmailAddress => 'ईमेल पता';

  @override
  String get profilePhoneNumber => 'फ़ोन नंबर';

  @override
  String get profileNotProvided => 'नहीं दिया गया';

  @override
  String get profileAccountType => 'खाते का प्रकार';

  @override
  String get profileSession => 'सेशन';

  @override
  String get profileSignOutDevice => 'इस डिवाइस पर Shopspot से साइन आउट करें।';

  @override
  String get profileEmailMissing => 'ईमेल नहीं दिया गया';

  @override
  String profileMemberSince(String date) {
    return 'सदस्य बने: $date';
  }

  @override
  String get profileVendorDescription =>
      'अपनी दुकान प्रबंधित करें और ग्राहकों से जुड़ें।';

  @override
  String get profileCustomerDescription =>
      'स्थानीय दुकानें देखें और अपनी पूछताछ एक जगह रखें।';

  @override
  String get profileDefaultName => 'Shopspot उपयोगकर्ता';

  @override
  String profileAccountLabel(String role) {
    return '$role खाता';
  }

  @override
  String get supportTitle => 'जो';

  @override
  String get supportContactTeam => 'टीम से संपर्क करें';

  @override
  String get supportContinue => 'जारी रखें';

  @override
  String get supportNewChat => 'नई चैट';

  @override
  String get supportEndChat => 'चैट समाप्त करें';

  @override
  String get supportEndDeletePrompt => 'यह चैट समाप्त करके हटाएँ?';

  @override
  String get supportSendMessage => 'संदेश भेजें';

  @override
  String get supportVoiceStart => 'बोलकर लिखें';

  @override
  String get supportVoiceStop => 'आवाज़ सुनना रोकें';

  @override
  String get supportVoiceListening => 'सुन रहा है… अपना सवाल बोलें';

  @override
  String get supportVoicePreparing => 'आवाज़ पहचानने की तैयारी हो रही है…';

  @override
  String get supportVoiceUnavailable =>
      'आवाज़ इनपुट उपलब्ध नहीं है। माइक्रोफ़ोन और वाक् पहचान की अनुमति जाँचें।';

  @override
  String get supportVoiceLocaleUnavailable =>
      'इस डिवाइस पर इस भाषा में आवाज़ इनपुट उपलब्ध नहीं है।';

  @override
  String get supportVoiceReply => 'जवाब सुनें';

  @override
  String get supportVoicePlaybackUnavailable =>
      'इस डिवाइस पर जवाब सुनाना उपलब्ध नहीं है।';

  @override
  String get supportPromptGeneral => 'मैं आपकी किस तरह मदद कर सकता हूँ?';

  @override
  String get supportPromptProduct => 'उत्पाद ढूँढ़ने में मदद करें';

  @override
  String get supportPromptShop => 'मैं अपनी दुकान कैसे प्रबंधित करूँ?';

  @override
  String get assistantAskHint => 'दुकानों, उत्पादों, ऑफ़र के बारे में पूछें...';

  @override
  String get supportIdleTitle =>
      'अभी भी हैं? इस चैट के लिए क्या करना है चुनें।';

  @override
  String get supportIdleExpiry =>
      '30 दिनों तक निष्क्रिय चैट अपने आप हटा दी जाती हैं।';

  @override
  String supportLoadFailure(String error) {
    return 'बातचीत लोड करना विफल रहा: $error';
  }

  @override
  String supportEndFailure(String error) {
    return 'चैट समाप्त नहीं हो सकी: $error';
  }

  @override
  String supportStartFailure(String error) {
    return 'नई चैट शुरू नहीं हो सकी: $error';
  }

  @override
  String get supportEndDeleteContent =>
      'यह बातचीत और इसके संदेश अभी हटा दिए जाएँगे।';

  @override
  String get assistantWelcome =>
      'नमस्ते। LocalBiz का उपयोग करने या आपके पास की दुकानों और उत्पादों के बारे में पूछें। मैं केवल ऐप के डेटा से जवाब देता हूँ।';

  @override
  String get assistantFooter => 'जवाब केवल ऐप के डेटा से आते हैं।';

  @override
  String get assistantLimit => 'आज की सीमा पूरी हो गई है। कल फिर कोशिश करें।';

  @override
  String get assistantUnavailable => 'सहायता सहायक अभी उपलब्ध नहीं है।';

  @override
  String get assistantTimeout =>
      'सहायता सहायक को बहुत समय लगा। फिर कोशिश करें।';

  @override
  String get assistantSignIn => 'कृपया फिर से साइन इन करें।';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonDelete => 'हटाएँ';

  @override
  String get commonSearch => 'खोजें';

  @override
  String get commonLoading => 'लोड हो रहा है...';

  @override
  String get commonUnknownShop => 'अज्ञात दुकान';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonOpen => 'खुला';

  @override
  String get commonClosed => 'बंद';

  @override
  String get shopOpenMapsButton => 'नक्शे में खोलें';

  @override
  String get productInStock => 'स्टॉक में है';

  @override
  String get productOutOfStock => 'स्टॉक में नहीं है';

  @override
  String get commonDescription => 'विवरण';

  @override
  String get shopDetails => 'दुकान का विवरण';

  @override
  String commonContactNumber(String number) {
    return 'संपर्क: $number';
  }

  @override
  String get productEnquireButton => 'इस उत्पाद के बारे में पूछताछ करें';

  @override
  String errorSearch(String error) {
    return 'खोज विफल: $error';
  }

  @override
  String errorLoadShops(String error) {
    return 'दुकानें लोड करना विफल रहा: $error';
  }

  @override
  String get errorNetwork => 'इंटरनेट कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get languageNameEn => 'English';

  @override
  String get languageNameKn => 'ಕನ್ನಡ';

  @override
  String get languageNameHi => 'हिन्दी';

  @override
  String get languageButtonTooltip => 'भाषा बदलें';

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeDark => 'गहरा';
}
