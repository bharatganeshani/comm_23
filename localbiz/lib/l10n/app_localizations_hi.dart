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
  String get navHelp => 'सहायता';

  @override
  String get authLogin => 'लॉग इन';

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
  String get vendorAddProduct => 'उत्पाद जोड़ें';

  @override
  String get vendorDelete => 'हटाएँ';

  @override
  String get vendorCancel => 'रद्द करें';

  @override
  String get analyticsRefresh => 'विश्लेषण रीफ़्रेश करें';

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
