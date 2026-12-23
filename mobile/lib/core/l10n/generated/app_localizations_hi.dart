// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'COLLET VENTURES';

  @override
  String get appTagline => 'साइट का काम, समय पर दर्ज।';

  @override
  String get commonOk => 'ठीक है';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get loginIdentifierLabel => 'मोबाइल नंबर या ई-मेल';

  @override
  String get loginIdentifierRequired => 'अपना मोबाइल नंबर या ई-मेल डालें।';

  @override
  String get loginPasswordLabel => 'पासवर्ड';

  @override
  String get loginPasswordRequired => 'अपना पासवर्ड डालें।';

  @override
  String get loginShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get loginHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get loginSubmit => 'साइन इन करें';

  @override
  String get loginForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get loginSessionEnded => 'आपका सत्र खत्म हो गया है। कृपया फिर से साइन इन करें।';

  @override
  String get loginDevQuickSignIn => 'जल्दी साइन इन (डेवलपमेंट बिल्ड)';

  @override
  String get forgotTitle => 'पासवर्ड भूल गए';

  @override
  String get forgotBody =>
      'जिस मोबाइल नंबर या ई-मेल से आप साइन इन करते हैं, वह डालें। अगर आपके खाते में ई-मेल है, तो हम उस पर 6 अंकों का कोड भेजेंगे।';

  @override
  String get forgotSend => 'कोड भेजें';

  @override
  String get forgotSendAgain => 'नया कोड भेजें';

  @override
  String get forgotHaveCode => 'मेरे पास कोड है';

  @override
  String get resetTitle => 'पासवर्ड बदलें';

  @override
  String get resetCodeLabel => '6 अंकों का कोड';

  @override
  String get resetCodeInvalid => 'ई-मेल में आया 6 अंकों का कोड डालें।';

  @override
  String get resetSubmit => 'नया पासवर्ड रखें';

  @override
  String get resetDone => 'पासवर्ड बदल गया। नए पासवर्ड से साइन इन करें।';

  @override
  String get changePasswordTitle => 'पासवर्ड बदलें';

  @override
  String get changePasswordForcedBody =>
      'आपके एडमिन ने आपको अस्थायी पासवर्ड दिया है। आगे बढ़ने के लिए अपना पासवर्ड चुनें।';

  @override
  String get temporaryPasswordLabel => 'अस्थायी पासवर्ड';

  @override
  String get currentPasswordLabel => 'मौजूदा पासवर्ड';

  @override
  String get newPasswordLabel => 'नया पासवर्ड';

  @override
  String get confirmPasswordLabel => 'नया पासवर्ड दोबारा डालें';

  @override
  String get passwordHelper => 'कम से कम 8 अक्षर, अक्षरों और अंकों के साथ।';

  @override
  String get passwordTooShort => 'कम से कम 8 अक्षर रखें।';

  @override
  String get passwordNeedsLettersAndNumbers => 'अक्षर और अंक दोनों रखें।';

  @override
  String get passwordsDontMatch => 'दोनों पासवर्ड एक जैसे नहीं हैं।';

  @override
  String get changePasswordSubmit => 'पासवर्ड सेव करें';

  @override
  String get changePasswordDone => 'आपका पासवर्ड बदल गया है।';

  @override
  String get roleAdmin => 'एडमिन';

  @override
  String get roleEngineer => 'इंजीनियर';

  @override
  String get roleStaff => 'स्टाफ';

  @override
  String get serverChecking => 'सर्वर जाँच रहे हैं…';

  @override
  String get serverConnected => 'सर्वर जुड़ा है';

  @override
  String get serverUnreachable => 'सर्वर से संपर्क नहीं हो पा रहा';

  @override
  String serverDetails(String environment, String version, String time) {
    return '$environment · v$version · सर्वर समय $time';
  }

  @override
  String get navDashboard => 'डैशबोर्ड';

  @override
  String get navSites => 'साइटें';

  @override
  String get navPayments => 'भुगतान';

  @override
  String get navPeople => 'लोग';

  @override
  String get navAlerts => 'सूचनाएँ';

  @override
  String get navUpdates => 'अपडेट';

  @override
  String get navIssues => 'समस्याएँ';

  @override
  String get navHome => 'होम';

  @override
  String get navAttendance => 'हाज़िरी';

  @override
  String get navHistory => 'इतिहास';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get screenNotifications => 'सूचनाएँ';

  @override
  String get profileTitle => 'प्रोफ़ाइल';

  @override
  String get profilePhone => 'मोबाइल';

  @override
  String get profileEmail => 'ई-मेल';

  @override
  String get profileEmployeeId => 'कर्मचारी ID';

  @override
  String get profileSite => 'साइट';

  @override
  String get profileEngineer => 'इंजीनियर';

  @override
  String get profileSites => 'आपकी साइटें';

  @override
  String get profileChangePassword => 'पासवर्ड बदलें';

  @override
  String get profileServerSection => 'सर्वर';

  @override
  String get profileSignOut => 'साइन आउट';

  @override
  String get profileSignOutConfirmTitle => 'साइन आउट करें?';

  @override
  String get profileSignOutConfirmBody => 'ऐप इस्तेमाल करने के लिए आपको फिर से साइन इन करना होगा।';

  @override
  String get errorOffline => 'आप ऑफ़लाइन हैं। इंटरनेट कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get errorTimeout => 'सर्वर जवाब देने में बहुत समय ले रहा है। कृपया फिर कोशिश करें।';

  @override
  String get errorSessionExpired => 'आपका सत्र खत्म हो गया है। कृपया फिर से साइन इन करें।';

  @override
  String get errorForbidden => 'आपको यह करने की अनुमति नहीं है।';

  @override
  String get errorNotFound => 'आप जो ढूँढ रहे थे वह नहीं मिला।';

  @override
  String get errorRateLimited => 'बहुत ज़्यादा कोशिशें। थोड़ा रुककर फिर कोशिश करें।';

  @override
  String get errorServiceUnavailable => 'सेवा अभी उपलब्ध नहीं है। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get errorServer => 'हमारी तरफ़ कुछ गड़बड़ हुई। कृपया फिर कोशिश करें।';

  @override
  String get errorBadRequest => 'इस अनुरोध में कुछ गलत था। कृपया फिर कोशिश करें।';

  @override
  String get errorFileTooLarge => 'फ़ाइल बहुत बड़ी है।';

  @override
  String get errorUnexpected => 'कुछ अनपेक्षित हुआ। कृपया फिर कोशिश करें।';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get commonEdit => 'बदलें';

  @override
  String get commonAdd => 'जोड़ें';

  @override
  String get commonCopy => 'कॉपी करें';

  @override
  String get commonCopied => 'कॉपी हो गया';

  @override
  String get commonAll => 'सभी';

  @override
  String get commonMore => 'और';

  @override
  String get commonNone => 'कोई नहीं';

  @override
  String get commonActive => 'सक्रिय';

  @override
  String get commonInactive => 'निष्क्रिय';

  @override
  String get commonCall => 'कॉल करें';

  @override
  String get commonOpenMap => 'मैप में खोलें';

  @override
  String get commonOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get validationRequired => 'ज़रूरी है';

  @override
  String get validationQuantity => 'मात्रा डालें, जैसे 60 या 12.5।';

  @override
  String get validationAmount => 'रकम डालें, जैसे 1500000';

  @override
  String get validationPhone => '10 अंकों का मोबाइल नंबर डालें';

  @override
  String get validationEmail => 'सही ई-मेल पता डालें';

  @override
  String get validationNumber => 'एक संख्या डालें';

  @override
  String validationRange(int min, int max) {
    return '$min और $max के बीच की संख्या डालें';
  }

  @override
  String get siteStatusNotStarted => 'शुरू नहीं हुआ';

  @override
  String get siteStatusInProgress => 'चल रहा है';

  @override
  String get siteStatusOnHold => 'रुका हुआ';

  @override
  String get siteStatusCompleted => 'पूरा हुआ';

  @override
  String get designationMason => 'मिस्त्री';

  @override
  String get designationHelper => 'हेल्पर';

  @override
  String get designationElectrician => 'इलेक्ट्रीशियन';

  @override
  String get designationCarpenter => 'बढ़ई';

  @override
  String get designationPlumber => 'प्लंबर';

  @override
  String get designationSupervisor => 'सुपरवाइज़र';

  @override
  String get designationPainter => 'पेंटर';

  @override
  String get designationGeneralWorker => 'सामान्य मज़दूर';

  @override
  String get milestonePaid => 'भुगतान हुआ';

  @override
  String get milestonePartiallyPaid => 'कुछ भुगतान हुआ';

  @override
  String get milestonePending => 'बाकी';

  @override
  String get milestoneOverdue => 'समय निकल गया';

  @override
  String get slotMorning => 'सुबह';

  @override
  String get slotAfternoon => 'दोपहर';

  @override
  String get slotEvening => 'शाम';

  @override
  String get slotStateUpcoming => 'आने वाला';

  @override
  String get slotStatePending => 'बाकी';

  @override
  String get slotStateSubmitted => 'भेजा गया';

  @override
  String get slotStateMissing => 'छूट गया';

  @override
  String get slotStateNotExpected => 'ज़रूरी नहीं';

  @override
  String get attendancePresent => 'हाज़िर';

  @override
  String get attendanceLate => 'देर से';

  @override
  String get attendanceHalfDay => 'आधा दिन';

  @override
  String get attendanceAbsent => 'गैरहाज़िर';

  @override
  String get priorityLow => 'कम';

  @override
  String get priorityMedium => 'मध्यम';

  @override
  String get priorityHigh => 'ज़्यादा';

  @override
  String get priorityCritical => 'बहुत ज़रूरी';

  @override
  String get issueStatusOpen => 'खुला';

  @override
  String get issueStatusInProgress => 'काम चल रहा है';

  @override
  String get issueStatusResolved => 'सुलझ गया';

  @override
  String dashboardHoliday(String name) {
    return 'आज छुट्टी है ($name)। कोई अपडेट नहीं चाहिए।';
  }

  @override
  String get dashboardDayOff => 'आज काम का दिन नहीं है। कोई अपडेट नहीं चाहिए।';

  @override
  String get statActiveSites => 'चालू साइटें';

  @override
  String get statClients => 'क्लाइंट';

  @override
  String get statEngineers => 'इंजीनियर';

  @override
  String get statStaff => 'स्टाफ';

  @override
  String get paymentsTitle => 'भुगतान';

  @override
  String get paymentsContract => 'कॉन्ट्रैक्ट राशि';

  @override
  String get paymentsReceived => 'मिला';

  @override
  String get paymentsPending => 'बाकी';

  @override
  String get paymentsOverdue => 'समय निकल गया';

  @override
  String paymentsOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count किस्तें', one: '1 किस्त');
    return '$_temp0';
  }

  @override
  String get todayUpdatesTitle => 'आज के अपडेट';

  @override
  String updatesSubmittedOf(int submitted, int expected) {
    return '$expected में से $submitted भेजे गए';
  }

  @override
  String updatesMissing(int count) {
    return 'छूटे $count';
  }

  @override
  String updatesPending(int count) {
    return 'बाकी $count';
  }

  @override
  String updatesUpcoming(int count) {
    return 'आने वाले $count';
  }

  @override
  String updatesNotCheckedIn(int count) {
    return 'चेक-इन नहीं $count';
  }

  @override
  String get issuesOpen => 'खुली समस्याएँ';

  @override
  String issuesCritical(int count) {
    return '$count बहुत ज़रूरी';
  }

  @override
  String get attentionTitle => 'ध्यान दें';

  @override
  String get attentionNothing => 'अभी किसी चीज़ पर ध्यान देने की ज़रूरत नहीं।';

  @override
  String attentionMissing(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count अपडेट छूटे', one: '1 अपडेट छूटा');
    return '$_temp0: $names';
  }

  @override
  String attentionNotCheckedIn(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count लोगों ने', one: '1 व्यक्ति ने');
    return '$_temp0 चेक-इन नहीं किया: $names';
  }

  @override
  String attentionOverdue(String title, String amount, String date) {
    return 'समय निकल गया: $title, $amount $date से';
  }

  @override
  String attentionCritical(String title) {
    return 'बहुत ज़रूरी समस्या: $title';
  }

  @override
  String get siteActivityTitle => 'आज साइट पर काम';

  @override
  String siteActivityLast(String time) {
    return 'आखिरी गतिविधि $time';
  }

  @override
  String get siteActivityNone => 'अभी कोई गतिविधि नहीं';

  @override
  String staffCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टाफ',
      one: '1 स्टाफ',
      zero: 'कोई स्टाफ नहीं',
    );
    return '$_temp0';
  }

  @override
  String get siteNoEngineer => 'कोई इंजीनियर नहीं लगाया';

  @override
  String get sitesTitle => 'साइटें';

  @override
  String get clientsTitle => 'क्लाइंट';

  @override
  String get sitesSearch => 'साइट खोजें';

  @override
  String get clientsSearch => 'क्लाइंट खोजें';

  @override
  String get sitesEmpty => 'कोई साइट नहीं मिली।';

  @override
  String get clientsEmpty => 'कोई क्लाइंट नहीं मिला।';

  @override
  String get siteNew => 'नई साइट';

  @override
  String get siteEdit => 'साइट बदलें';

  @override
  String get clientNew => 'नया क्लाइंट';

  @override
  String get clientEdit => 'क्लाइंट बदलें';

  @override
  String get siteTabOverview => 'जानकारी';

  @override
  String get siteTabTeam => 'टीम';

  @override
  String get siteTabPayments => 'भुगतान';

  @override
  String get siteTabUpdates => 'अपडेट';

  @override
  String get siteTabIssues => 'समस्याएँ';

  @override
  String get siteTabStock => 'स्टॉक';

  @override
  String siteProgress(int percent) {
    return 'प्रगति $percent%';
  }

  @override
  String get siteClient => 'क्लाइंट';

  @override
  String get siteContact => 'साइट संपर्क';

  @override
  String get siteAddress => 'पता';

  @override
  String get siteStart => 'शुरू होने की तारीख';

  @override
  String get siteExpectedCompletion => 'पूरा होने की संभावित तारीख';

  @override
  String get siteLocation => 'जगह';

  @override
  String siteGeofence(int meters) {
    return '$meters मी. के अंदर अपडेट साइट पर माने जाते हैं';
  }

  @override
  String get siteEngineers => 'इंजीनियर';

  @override
  String get siteStaff => 'स्टाफ';

  @override
  String get siteManageEngineers => 'इंजीनियर बदलें';

  @override
  String get siteAssignStaff => 'स्टाफ जोड़ें';

  @override
  String get siteNoStaff => 'अभी कोई स्टाफ नहीं लगाया।';

  @override
  String get siteNoEngineers => 'अभी कोई इंजीनियर नहीं लगाया।';

  @override
  String siteOpenIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खुली समस्याएँ',
      one: '1 खुली समस्या',
      zero: 'कोई खुली समस्या नहीं',
    );
    return '$_temp0';
  }

  @override
  String get fieldSiteName => 'साइट का नाम';

  @override
  String get fieldSiteCode => 'साइट ID';

  @override
  String get fieldCodeHelper => 'अगला नंबर लेने के लिए खाली छोड़ें';

  @override
  String get fieldClient => 'क्लाइंट';

  @override
  String get fieldContactName => 'संपर्क का नाम';

  @override
  String get fieldContactPhone => 'संपर्क फ़ोन';

  @override
  String get fieldAddress => 'पता';

  @override
  String get fieldStartDate => 'शुरू होने की तारीख';

  @override
  String get fieldExpectedCompletion => 'पूरा होने की संभावित तारीख';

  @override
  String get fieldContractAmount => 'कॉन्ट्रैक्ट राशि';

  @override
  String get fieldStatus => 'स्थिति';

  @override
  String get fieldProgress => 'प्रगति (%)';

  @override
  String get fieldLatitude => 'अक्षांश';

  @override
  String get fieldLongitude => 'देशांतर';

  @override
  String get fieldGeofence => 'साइट का दायरा (मीटर)';

  @override
  String get useCurrentLocation => 'मेरी मौजूदा जगह लें';

  @override
  String get fieldEngineers => 'इंजीनियर';

  @override
  String get fieldName => 'नाम';

  @override
  String get fieldCompany => 'कंपनी';

  @override
  String get fieldPhone => 'मोबाइल नंबर';

  @override
  String get fieldEmail => 'ई-मेल';

  @override
  String get fieldNotes => 'नोट';

  @override
  String get fieldEmployeeCode => 'कर्मचारी ID';

  @override
  String get fieldJoiningDate => 'जॉइन करने की तारीख';

  @override
  String get fieldDesignation => 'काम';

  @override
  String get fieldSite => 'साइट';

  @override
  String get fieldEngineer => 'इंजीनियर';

  @override
  String get siteSaved => 'साइट सेव हो गई।';

  @override
  String get clientSaved => 'क्लाइंट सेव हो गया।';

  @override
  String get personSaved => 'सेव हो गया।';

  @override
  String get locationServiceOff => 'लोकेशन (GPS) चालू करें और फिर कोशिश करें।';

  @override
  String get locationPermissionDenied => 'इसके लिए लोकेशन की अनुमति दें।';

  @override
  String get locationPermissionForever => 'लोकेशन की अनुमति बंद है। सेटिंग्स में चालू करें।';

  @override
  String get locationNoFix => 'आपकी लोकेशन नहीं मिली। खुली जगह पर जाकर फिर कोशिश करें।';

  @override
  String get clientSites => 'साइटें';

  @override
  String get clientNoSites => 'इस क्लाइंट की अभी कोई साइट नहीं।';

  @override
  String get peopleTitle => 'लोग';

  @override
  String get engineersTitle => 'इंजीनियर';

  @override
  String get staffTitle => 'स्टाफ';

  @override
  String get peopleSearch => 'नाम, फ़ोन या ID से खोजें';

  @override
  String get engineersEmpty => 'कोई इंजीनियर नहीं मिला।';

  @override
  String get staffEmpty => 'कोई स्टाफ नहीं मिला।';

  @override
  String get engineerNew => 'नया इंजीनियर';

  @override
  String get staffNew => 'नया स्टाफ';

  @override
  String get filterActive => 'सक्रिय';

  @override
  String get filterInactive => 'निष्क्रिय';

  @override
  String get filterUnassigned => 'बिना साइट';

  @override
  String get personLastSignIn => 'आखिरी साइन इन';

  @override
  String get personNeverSignedIn => 'कभी साइन इन नहीं किया';

  @override
  String get personPasswordPending => 'अगले साइन इन पर अपना पासवर्ड रखना होगा';

  @override
  String get personSites => 'साइटें';

  @override
  String get personSupervises => 'इनके अधीन';

  @override
  String get personAssignment => 'साइटें और इंजीनियर';

  @override
  String get personNotAssigned => 'किसी साइट पर नहीं लगाया';

  @override
  String get personAssign => 'साइट पर लगाएँ';

  @override
  String get personChangeAssignment => 'साइट बदलें';

  @override
  String get personUnassign => 'साइट से हटाएँ';

  @override
  String personUnassignConfirm(String name, String site) {
    return '$name को $site से हटाएँ?';
  }

  @override
  String get personResetPassword => 'पासवर्ड रीसेट करें';

  @override
  String get personResetConfirmTitle => 'पासवर्ड रीसेट करें?';

  @override
  String personResetConfirmBody(String name) {
    return '$name साइन आउट हो जाएँगे और अस्थायी पासवर्ड से साइन इन करके नया पासवर्ड चुनेंगे।';
  }

  @override
  String get personDeactivate => 'निष्क्रिय करें';

  @override
  String get personActivate => 'सक्रिय करें';

  @override
  String personDeactivateConfirmTitle(String name) {
    return '$name को निष्क्रिय करें?';
  }

  @override
  String get personDeactivateConfirmBody =>
      'वे साइन आउट होंगे और अपनी साइटों से हटा दिए जाएँगे। उनका इतिहास रखा जाएगा।';

  @override
  String get tempPasswordTitle => 'अस्थायी पासवर्ड';

  @override
  String tempPasswordBody(String name) {
    return 'यह पासवर्ड $name को दें। साइन इन करते समय वे अपना पासवर्ड चुनेंगे।';
  }

  @override
  String assignTitle(String name) {
    return '$name को लगाएँ';
  }

  @override
  String get assignNoEngineers => 'इस साइट पर अभी कोई इंजीनियर नहीं है। पहले साइट पर इंजीनियर जोड़ें।';

  @override
  String get assignSave => 'लगाएँ';

  @override
  String siteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साइटें',
      one: '1 साइट',
      zero: 'कोई साइट नहीं',
    );
    return '$_temp0';
  }

  @override
  String assignStaffToSite(String site) {
    return '$site में स्टाफ जोड़ें';
  }

  @override
  String get fieldStaffMember => 'स्टाफ सदस्य';

  @override
  String get assignNoUnassignedStaff => 'सभी पहले से इस साइट पर हैं। लोग में जाकर नया स्टाफ जोड़ें।';

  @override
  String get engineerEdit => 'इंजीनियर बदलें';

  @override
  String get staffEdit => 'स्टाफ बदलें';

  @override
  String get personNoSites => 'किसी साइट पर नहीं लगाया।';

  @override
  String get personSupervisesNone => 'अभी कोई स्टाफ इनके अधीन नहीं।';

  @override
  String personActivated(String name) {
    return '$name फिर से सक्रिय हैं।';
  }

  @override
  String personDeactivated(String name) {
    return '$name को निष्क्रिय कर दिया गया।';
  }

  @override
  String get personInactiveBanner => 'यह खाता निष्क्रिय है। वे साइन इन नहीं कर सकते।';

  @override
  String get filterDesignation => 'काम';

  @override
  String get personInitialSitesHelper => 'वैकल्पिक। बाद में हर साइट के टीम टैब से बदल सकते हैं।';

  @override
  String get personInitialAssignment => 'अभी साइट पर लगाएँ (वैकल्पिक)';

  @override
  String get siteLocationHelp => 'अपडेट भेजते समय स्टाफ साइट पर है या नहीं, यह जाँचने के लिए।';

  @override
  String get validationCompletionBeforeStart => 'शुरू होने की तारीख या उसके बाद होनी चाहिए';

  @override
  String get siteNoMilestones => 'अभी कोई भुगतान किस्त नहीं।';

  @override
  String milestoneDue(String date) {
    return '$date तक';
  }

  @override
  String milestonePaidOf(String paid, String amount) {
    return '$amount में से $paid भुगतान हुआ';
  }

  @override
  String get siteEngineersSaved => 'इंजीनियर बदल दिए गए।';

  @override
  String staffAssigned(String name, String site) {
    return '$name को $site पर लगाया गया।';
  }

  @override
  String staffUnassigned(String name) {
    return '$name को साइट से हटा दिया गया।';
  }

  @override
  String locationCaptured(int meters) {
    return 'लोकेशन सेट हुई (लगभग $meters मी. सटीक)।';
  }

  @override
  String get locationMocked => 'आपका फ़ोन नकली लोकेशन ऐप चला रहा है। उसे बंद करके फिर कोशिश करें।';

  @override
  String get locationClear => 'लोकेशन हटाएँ';

  @override
  String get siteNoLocation => 'कोई लोकेशन सेट नहीं। स्टाफ के अपडेट साइट से नहीं जाँचे जा सकते।';

  @override
  String get siteContactNone => 'कोई साइट संपर्क नहीं';

  @override
  String personSupervisedBy(String name) {
    return '$name के अधीन';
  }

  @override
  String get commonActions => 'और विकल्प';

  @override
  String get milestonesTitle => 'भुगतान की किस्तें';

  @override
  String staffGreeting(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get staffYourEngineer => 'आपके इंजीनियर';

  @override
  String get staffNotAssigned => 'आप अभी किसी साइट पर नहीं लगे हैं। कृपया अपने इंजीनियर या एडमिन से बात करें।';

  @override
  String get attendanceTitle => 'हाज़िरी';

  @override
  String get attendanceToday => 'आज की हाज़िरी';

  @override
  String get checkIn => 'चेक इन';

  @override
  String get checkOut => 'चेक आउट';

  @override
  String get checkingLocation => 'आपकी लोकेशन ले रहे हैं…';

  @override
  String checkedInAt(String time) {
    return '$time पर चेक इन किया';
  }

  @override
  String checkedOutAt(String time) {
    return '$time पर चेक आउट किया';
  }

  @override
  String workedDuration(int hours, int minutes) {
    return '$hours घं $minutes मि काम किया';
  }

  @override
  String get notCheckedInYet => 'आपने अभी चेक इन नहीं किया है।';

  @override
  String get checkInDone => 'चेक इन हो गया। आपका दिन अच्छा रहे!';

  @override
  String get checkOutDone => 'चेक आउट हो गया। कल मिलते हैं!';

  @override
  String get checkOutConfirmTitle => 'अभी चेक आउट करें?';

  @override
  String get checkOutConfirmBody => 'आज आप फिर से चेक इन नहीं कर पाएँगे।';

  @override
  String get checkInNotToday => 'आज चेक इन की ज़रूरत नहीं।';

  @override
  String get locationFlagOutside => 'साइट से दूर';

  @override
  String get locationFlagMocked => 'नकली लोकेशन';

  @override
  String get locationFlagNoPermission => 'लोकेशन की अनुमति नहीं';

  @override
  String get locationFlagUnavailable => 'लोकेशन नहीं';

  @override
  String get locationFlagOk => 'साइट पर';

  @override
  String slotWindow(String start, String end) {
    return '$start – $end';
  }

  @override
  String get slotTakePhoto => 'फ़ोटो लें';

  @override
  String slotSentAt(String time) {
    return '$time पर भेजा';
  }

  @override
  String get slotSentOffline => 'बाद में भेजा (ऑफ़लाइन)';

  @override
  String slotOpensAt(String time) {
    return '$time पर खुलेगा';
  }

  @override
  String slotDueBy(String time) {
    return '$time तक भेजें';
  }

  @override
  String get slotCheckInFirst => 'यह अपडेट भेजने के लिए पहले चेक इन करें।';

  @override
  String get slotSavedOnPhone => 'फ़ोन में सेव है, भेजने का इंतज़ार';

  @override
  String captureTitle(String slot) {
    return '$slot अपडेट';
  }

  @override
  String get captureRetake => 'फिर से लें';

  @override
  String get captureFromGallery => 'गैलरी से चुनें';

  @override
  String get captureGalleryNote => 'गैलरी की फ़ोटो जाँच के लिए चिह्नित होती हैं। जहाँ तक हो सके कैमरा इस्तेमाल करें।';

  @override
  String get captureDescriptionLabel => 'क्या काम हुआ?';

  @override
  String get captureDescriptionHint => 'जैसे दूसरी मंज़िल पर पूर्व की तरफ़ प्लास्टर';

  @override
  String get captureDescriptionTooShort => 'काम के बारे में कुछ शब्द लिखें।';

  @override
  String get capturePhotoRequired => 'पहले काम की फ़ोटो लें।';

  @override
  String get captureSend => 'अपडेट भेजें';

  @override
  String captureSending(int percent) {
    return 'भेज रहे हैं… $percent%';
  }

  @override
  String captureSent(String slot) {
    return '$slot अपडेट भेजा गया।';
  }

  @override
  String get captureQueued => 'कनेक्शन नहीं है। आपका अपडेट सेव है और अपने-आप भेज दिया जाएगा।';

  @override
  String captureLocationFound(int meters) {
    return 'लोकेशन मिली (लगभग $meters मी. सटीक)';
  }

  @override
  String get captureLocationMarked => 'अपडेट बिना लोकेशन के भेजा जाएगा और चिह्नित होगा।';

  @override
  String get captureCameraFailed => 'कैमरा नहीं खुला। कृपया फिर कोशिश करें।';

  @override
  String get queueTitle => 'भेजने का इंतज़ार';

  @override
  String get queueWaiting => 'कनेक्शन का इंतज़ार';

  @override
  String get queueSending => 'भेज रहे हैं…';

  @override
  String queueFailed(String reason) {
    return 'नहीं भेजा गया: $reason';
  }

  @override
  String queueTaken(String slot, String time) {
    return '$slot · $time पर ली गई';
  }

  @override
  String get queueDiscard => 'हटाएँ';

  @override
  String get queueDiscardTitle => 'यह अपडेट हटाएँ?';

  @override
  String get queueDiscardBody => 'फ़ोटो और विवरण इस फ़ोन से हट जाएँगे।';

  @override
  String get queueSendNow => 'अभी भेजें';

  @override
  String get historyTitle => 'आपके अपडेट';

  @override
  String get historyEmpty => 'अभी कोई अपडेट नहीं।';

  @override
  String get attendanceHistoryTitle => 'पिछले दिन';

  @override
  String get attendanceHistoryEmpty => 'अभी कोई हाज़िरी नहीं।';

  @override
  String get photoAwaitingReview => 'फ़ोटो जाँच का इंतज़ार';

  @override
  String get photoReviewed => 'फ़ोटो जाँच हुई, हटाई जा रही है';

  @override
  String get photoRemovedReviewed => 'फ़ोटो जाँच के बाद हटाई गई';

  @override
  String get photoRemovedExpired => 'जाँच का समय खत्म होने पर फ़ोटो हटाई गई';

  @override
  String get photoFromGallery => 'गैलरी से';

  @override
  String get notificationsEmpty => 'सब देख लिया।';

  @override
  String get notificationsMarkAllRead => 'सभी को पढ़ा हुआ करें';

  @override
  String get timeJustNow => 'अभी-अभी';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes मि पहले';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours घं पहले';
  }

  @override
  String timeYesterday(String time) {
    return 'कल, $time';
  }

  @override
  String get notificationUnread => 'नहीं पढ़ा';

  @override
  String get statYourSites => 'आपकी साइटें';

  @override
  String get reviewTitle => 'जाँचने के लिए फ़ोटो';

  @override
  String get reviewEmpty => 'सभी फ़ोटो जाँच ली गई हैं।';

  @override
  String get siteTabToday => 'आज';

  @override
  String get boardNoStaff => 'इस साइट पर कोई स्टाफ नहीं।';

  @override
  String get boardNotCheckedIn => 'चेक इन नहीं';

  @override
  String boardCheckedIn(String time) {
    return 'आए $time';
  }

  @override
  String boardCheckedOut(String time) {
    return 'गए $time';
  }

  @override
  String get boardPreviousDay => 'पिछला दिन';

  @override
  String get boardNextDay => 'अगला दिन';

  @override
  String get boardToReview => 'जाँचना है';

  @override
  String photoViewerTitle(String name, String slot) {
    return '$name · $slot';
  }

  @override
  String get photoDeleted => 'यह फ़ोटो हटा दी गई है। फ़ोटो जाँच के बाद या एक दिन बाद हटती हैं। अपडेट रखा जाता है।';

  @override
  String get photoLoadFailed => 'फ़ोटो लोड नहीं हुई।';

  @override
  String updateTakenAt(String time) {
    return '$time पर ली गई';
  }

  @override
  String updateSentAt(String time) {
    return '$time पर भेजी गई';
  }

  @override
  String updateDistance(int meters) {
    return 'साइट से $meters मी.';
  }

  @override
  String get reviewEngineerDone => 'इंजीनियर ने जाँचा';

  @override
  String get reviewEngineerPending => 'इंजीनियर ने नहीं जाँचा';

  @override
  String get reviewAdminDone => 'एडमिन ने जाँचा';

  @override
  String get reviewAdminPending => 'एडमिन ने नहीं जाँचा';

  @override
  String get engineerUpdatesTitle => 'एडमिन को अपडेट';

  @override
  String get engineerUpdateNew => 'नया अपडेट';

  @override
  String get engineerUpdatesEmpty => 'अभी कोई अपडेट नहीं।';

  @override
  String get engineerUpdateSent => 'अपडेट एडमिन को भेजा गया।';

  @override
  String engineerUpdateSeen(String time) {
    return 'एडमिन ने देखा $time';
  }

  @override
  String get engineerUpdateNotSeen => 'एडमिन ने अभी नहीं देखा';

  @override
  String get engineerUpdateTypeProgress => 'प्रगति';

  @override
  String get engineerUpdateTypeCompletedWork => 'पूरा हुआ काम';

  @override
  String get engineerUpdateTypeMaterialsRequired => 'सामान चाहिए';

  @override
  String get engineerUpdateTypeSafetyConcern => 'सुरक्षा की चिंता';

  @override
  String get engineerUpdateTypeClientRequirement => 'क्लाइंट की माँग';

  @override
  String get engineerUpdateTypeRemark => 'टिप्पणी';

  @override
  String get engineerUpdateTypeDailyReport => 'रोज़ की रिपोर्ट';

  @override
  String get fieldType => 'प्रकार';

  @override
  String get fieldPriority => 'प्राथमिकता';

  @override
  String get fieldTitle => 'शीर्षक';

  @override
  String get fieldTitleOptional => 'शीर्षक (वैकल्पिक)';

  @override
  String get fieldDescription => 'विवरण';

  @override
  String get fieldPhotos => 'फ़ोटो';

  @override
  String fieldProgressValue(int percent) {
    return 'साइट की प्रगति: $percent%';
  }

  @override
  String get photosAdd => 'फ़ोटो जोड़ें';

  @override
  String photosLimit(int max) {
    return 'ज़्यादा से ज़्यादा $max फ़ोटो';
  }

  @override
  String get photoCamera => 'कैमरा';

  @override
  String get photoGallery => 'गैलरी';

  @override
  String get commonRemove => 'हटाएँ';

  @override
  String get commonSend => 'भेजें';

  @override
  String get issuesTitle => 'समस्याएँ';

  @override
  String get issueNew => 'समस्या बताएँ';

  @override
  String get issuesEmpty => 'यहाँ कोई समस्या नहीं।';

  @override
  String get issueReportedDone => 'समस्या दर्ज हो गई।';

  @override
  String issueReportedBy(String name, String time) {
    return '$name ने बताई · $time';
  }

  @override
  String issueResolvedBy(String name, String time) {
    return '$name ने सुलझाई · $time';
  }

  @override
  String get issueStartWork => 'काम शुरू करें';

  @override
  String get issueResolve => 'सुलझ गई चिह्नित करें';

  @override
  String get issueReopen => 'फिर से खोलें';

  @override
  String get issueResolveTitle => 'समस्या सुलझाएँ';

  @override
  String get issueResolutionLabel => 'क्या किया गया?';

  @override
  String get issueUpdatedDone => 'समस्या अपडेट हो गई।';

  @override
  String get issueFilterUnresolved => 'अनसुलझी';

  @override
  String attachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count फ़ोटो', one: '1 फ़ोटो');
    return '$_temp0';
  }

  @override
  String get commonView => 'देखें';

  @override
  String get paymentsAll => 'सभी भुगतान';

  @override
  String get paymentsRecord => 'भुगतान दर्ज करें';

  @override
  String get paymentRecorded => 'भुगतान दर्ज हो गया।';

  @override
  String get paymentVoid => 'भुगतान रद्द करें';

  @override
  String get paymentVoidTitle => 'यह भुगतान रद्द करें?';

  @override
  String get paymentVoidBody => 'यह इतिहास में रद्द के रूप में रहेगा और साइट के कुल में नहीं गिना जाएगा।';

  @override
  String get paymentVoidReason => 'कारण';

  @override
  String get paymentVoided => 'भुगतान रद्द हो गया।';

  @override
  String paymentVoidedBy(String name, String reason) {
    return '$name ने रद्द किया: $reason';
  }

  @override
  String get paymentVoidChip => 'रद्द';

  @override
  String paymentRecordedBy(String name) {
    return '$name ने दर्ज किया';
  }

  @override
  String get paymentMethodCash => 'नकद';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodBankTransfer => 'बैंक ट्रांसफ़र';

  @override
  String get paymentMethodCheque => 'चेक';

  @override
  String get paymentMethodOther => 'अन्य';

  @override
  String get fieldAmount => 'रकम';

  @override
  String get fieldPaidOn => 'भुगतान की तारीख';

  @override
  String get fieldMethod => 'तरीका';

  @override
  String get fieldReference => 'संदर्भ (चेक या UTR नं.)';

  @override
  String get fieldRemarks => 'टिप्पणी';

  @override
  String get fieldDueDate => 'देय तारीख';

  @override
  String get milestoneAdd => 'किस्त जोड़ें';

  @override
  String get milestoneEdit => 'किस्त बदलें';

  @override
  String get milestoneSaved => 'किस्त सेव हो गई।';

  @override
  String get milestoneDelete => 'किस्त हटाएँ';

  @override
  String get milestoneDeleteTitle => 'यह किस्त हटाएँ?';

  @override
  String get milestoneDeleteBody => 'भुगतान दर्ज रहेंगे और बाकी किस्तों में गिने जाएँगे।';

  @override
  String get milestoneDeleted => 'किस्त हटा दी गई।';

  @override
  String get paymentsEmpty => 'अभी कोई भुगतान नहीं।';

  @override
  String paymentsReceivedOf(String received, String contract) {
    return '$contract में से $received मिला';
  }

  @override
  String paymentsNextDue(String title, String amount, String date) {
    return 'अगली: $title · $amount $date तक';
  }

  @override
  String get paymentsShowVoided => 'रद्द भी दिखाएँ';

  @override
  String get paymentsReceivedTitle => 'मिले भुगतान';

  @override
  String get paymentsBySite => 'साइट के अनुसार';

  @override
  String get paymentsNoSites => 'अभी कोई साइट नहीं।';

  @override
  String get reportsTitle => 'रिपोर्ट';

  @override
  String get reportsEntrySubtitle => 'हाज़िरी, फ़ोटो अपडेट और बहुत कुछ, किसी भी तारीख का';

  @override
  String get reportsExport => 'CSV निकालें';

  @override
  String reportsTooLong(int days) {
    return 'ज़्यादा से ज़्यादा $days दिन चुनें।';
  }

  @override
  String reportsRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get reportsAllSites => 'सभी साइटें';

  @override
  String get reportKindSites => 'साइटें';

  @override
  String get reportKindStaff => 'स्टाफ';

  @override
  String get reportKindEngineers => 'इंजीनियर';

  @override
  String get reportKindPayments => 'भुगतान';

  @override
  String get reportKindStock => 'स्टॉक';

  @override
  String get reportPeriodThisWeek => 'इस हफ़्ते';

  @override
  String get reportPeriodThisMonth => 'इस महीने';

  @override
  String get reportPeriodLastMonth => 'पिछले महीने';

  @override
  String get reportPeriodCustom => 'तारीखें चुनें';

  @override
  String get reportsEmpty => 'इन तारीखों में बताने को कुछ नहीं।';

  @override
  String get reportsGroupUpdates => 'फ़ोटो अपडेट';

  @override
  String get reportsGroupAttendance => 'हाज़िरी';

  @override
  String get reportsGroupWork => 'अपडेट और समस्याएँ';

  @override
  String get reportsGroupReviews => 'फ़ोटो जाँच';

  @override
  String get reportsUpdatesSent => 'भेजे गए';

  @override
  String get reportsUpdatesMissed => 'छूटे';

  @override
  String get reportsSentOffline => 'ऑफ़लाइन भेजे';

  @override
  String get reportsLocationFlagged => 'लोकेशन चिह्नित';

  @override
  String get reportsEngineerUpdates => 'एडमिन को अपडेट';

  @override
  String get reportsIssuesOpened => 'खुली समस्याएँ';

  @override
  String get reportsIssuesResolved => 'सुलझी समस्याएँ';

  @override
  String get reportsIssuesOpenNow => 'अभी खुली';

  @override
  String get reportsIssuesReported => 'बताई गई समस्याएँ';

  @override
  String get reportsPhotos => 'फ़ोटो';

  @override
  String get reportsReviewed => 'जाँची गईं';

  @override
  String get reportsReviewRate => 'जाँच दर';

  @override
  String get reportsReviewMinutes => 'जाँच में लगे मिनट';

  @override
  String reportsCompliance(int percent) {
    return '$percent% भेजे';
  }

  @override
  String get reportsNothingDue => 'कुछ बाकी नहीं';

  @override
  String get reportsReceivedInRange => 'इन तारीखों में मिला';

  @override
  String reportsPaymentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count भुगतान', one: '1 भुगतान');
    return '$_temp0';
  }

  @override
  String get reportsInRange => 'इन तारीखों में';

  @override
  String get reportsReceivedToDate => 'अब तक मिला';

  @override
  String get reportsPaymentsInRange => 'इन तारीखों के भुगतान';

  @override
  String get reportsNoPayments => 'इन तारीखों में कोई भुगतान नहीं।';

  @override
  String get locationApproximate =>
      'सिर्फ़ अनुमानित लोकेशन की अनुमति है, इसलिए यह साइट से दूर दिख सकता है। इस ऐप के लिए \"सटीक लोकेशन\" चालू करें।';

  @override
  String get notFoundTitle => 'यह पेज उपलब्ध नहीं है';

  @override
  String get notFoundMessage => 'लिंक पुराना या गलत हो सकता है।';

  @override
  String get notFoundGoHome => 'होम पर जाएँ';

  @override
  String get fieldDate => 'तारीख';

  @override
  String get fieldNoteOptional => 'नोट (वैकल्पिक)';

  @override
  String get stockTitle => 'स्टॉक';

  @override
  String get stockEntrySubtitle => 'गोदाम, सामान और डिलीवरी';

  @override
  String get stockEngineerSubtitle => 'गोदामों में क्या है';

  @override
  String get stockDeliveriesToConfirm => 'पुष्टि करने वाली डिलीवरी';

  @override
  String stockLowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count का स्टॉक कम', one: '1 का स्टॉक कम');
    return '$_temp0';
  }

  @override
  String stockToConfirmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count पुष्टि बाकी', one: '1 पुष्टि बाकी');
    return '$_temp0';
  }

  @override
  String get stockGodowns => 'गोदाम';

  @override
  String get stockGodownLabel => 'गोदाम';

  @override
  String get stockSiteLabel => 'साइट';

  @override
  String get stockNoGodowns => 'अभी कोई गोदाम नहीं।';

  @override
  String get stockNoGodownsAdmin => 'अभी कोई गोदाम नहीं। ऊपर के मेनू से जोड़ें।';

  @override
  String stockArrivingCount(int count) {
    return '$count रास्ते में';
  }

  @override
  String get stockPlaceSupplier => 'सप्लायर';

  @override
  String get stockPlaceUsed => 'इस्तेमाल हुआ';

  @override
  String get stockPlaceWaste => 'बर्बाद';

  @override
  String get stockPlaceCount => 'गिनती सुधार';

  @override
  String get stockKindPurchase => 'खरीदा';

  @override
  String get stockKindTransfer => 'भेजा';

  @override
  String get stockKindUsage => 'इस्तेमाल हुआ';

  @override
  String get stockKindWriteOff => 'बर्बाद';

  @override
  String get stockKindAdjustment => 'गिनती सुधार';

  @override
  String get stockStatusOnTheWay => 'रास्ते में';

  @override
  String get stockStatusCancelled => 'रद्द';

  @override
  String get stockStatusShort => 'कम आया';

  @override
  String stockShortChip(String quantity) {
    return '$quantity कम';
  }

  @override
  String get stockLow => 'कम';

  @override
  String stockAndMore(String first, int count) {
    return '$first और $count और';
  }

  @override
  String get stockCountNoDifference => 'गिनती: कोई अंतर नहीं';

  @override
  String get stockEntryTitle => 'स्टॉक एंट्री';

  @override
  String get stockConfirm => 'पुष्टि करें';

  @override
  String get stockConfirmReceived => 'मिलने की पुष्टि करें';

  @override
  String stockReceiveIntro(String from, String date) {
    return '$date को $from से भेजा गया। असल में जो आया वह डालें।';
  }

  @override
  String get stockWhatArrived => 'क्या आया';

  @override
  String stockSentQuantity(String quantity) {
    return 'भेजा: $quantity';
  }

  @override
  String stockReceiveTooMuch(String quantity) {
    return 'सिर्फ़ $quantity भेजा गया था।';
  }

  @override
  String get stockShortNote => 'बाकी का क्या हुआ?';

  @override
  String get stockReceivePhotos => 'जो आया उसकी फ़ोटो';

  @override
  String get stockPhotoRequired => 'जो आया उसकी कम से कम एक फ़ोटो जोड़ें।';

  @override
  String get stockReceived => 'स्टॉक मिल गया।';

  @override
  String get stockReceivedTitle => 'मिला';

  @override
  String stockReceivedOf(String received, String sent) {
    return '$sent में से $received आया';
  }

  @override
  String stockReceivedBy(String name) {
    return '$name ने पुष्टि की';
  }

  @override
  String stockRecordedBy(String name) {
    return '$name ने दर्ज किया';
  }

  @override
  String stockDcNumberIs(String number) {
    return 'DC $number';
  }

  @override
  String stockBillNoIs(String number) {
    return 'बिल $number';
  }

  @override
  String stockAtRate(String price, String unit) {
    return '$price प्रति $unit';
  }

  @override
  String get stockTotalAmount => 'कुल';

  @override
  String get stockDcPhotos => 'डिलीवरी चालान की फ़ोटो';

  @override
  String get stockBillPhotos => 'बिल की फ़ोटो';

  @override
  String get stockBillPhotosOptional => 'बिल की फ़ोटो (वैकल्पिक)';

  @override
  String get stockPhotosOptional => 'फ़ोटो (वैकल्पिक)';

  @override
  String get stockDcPhotoRequired => 'डिलीवरी चालान की फ़ोटो जोड़ें।';

  @override
  String get stockCancel => 'एंट्री रद्द करें';

  @override
  String get stockCancelTitle => 'यह एंट्री रद्द करें?';

  @override
  String get stockCancelBody => 'स्टॉक जहाँ से आया था वहीं लौट जाएगा। एंट्री इतिहास में रद्द के रूप में रहेगी।';

  @override
  String get stockCancelReason => 'क्यों?';

  @override
  String get stockCancelled => 'एंट्री रद्द हो गई।';

  @override
  String stockCancelledBy(String name, String reason) {
    return '$name ने रद्द किया: $reason';
  }

  @override
  String get stockActionPurchase => 'स्टॉक अंदर';

  @override
  String get stockActionSend => 'स्टॉक भेजें';

  @override
  String get stockActionSendOn => 'गोदाम में लौटाएँ';

  @override
  String get stockActionUse => 'इस्तेमाल दर्ज करें';

  @override
  String get stockActionWriteOff => 'बर्बाद दर्ज करें';

  @override
  String get stockActionCount => 'स्टॉक गिनती';

  @override
  String get stockIntoGodown => 'गोदाम में';

  @override
  String get stockSendFrom => 'कहाँ से भेजें';

  @override
  String get stockSendTo => 'कहाँ भेजें';

  @override
  String get stockAt => 'कहाँ';

  @override
  String get stockChooseSource => 'पहले चुनें कि स्टॉक कहाँ से आएगा।';

  @override
  String get stockCountedOn => 'गिनती की तारीख';

  @override
  String get stockSupplier => 'सप्लायर (वैकल्पिक)';

  @override
  String get stockBillNo => 'बिल या इनवॉइस नंबर (वैकल्पिक)';

  @override
  String get stockDcNumber => 'DC नंबर';

  @override
  String get stockMaterials => 'सामान';

  @override
  String get stockMaterial => 'सामान';

  @override
  String get stockQuantity => 'मात्रा';

  @override
  String get stockCountedQuantity => 'गिनी गई मात्रा';

  @override
  String get stockRate => 'प्रति यूनिट दाम (₹)';

  @override
  String stockRatePer(String unit) {
    return 'प्रति $unit दाम (₹)';
  }

  @override
  String stockAvailable(String quantity) {
    return 'उपलब्ध: $quantity';
  }

  @override
  String stockOnBooks(String quantity) {
    return 'रिकॉर्ड में: $quantity';
  }

  @override
  String stockOnlyAvailable(String quantity) {
    return 'सिर्फ़ $quantity उपलब्ध है।';
  }

  @override
  String get stockAddMaterial => 'सामान जोड़ें';

  @override
  String get stockRemoveLine => 'हटाएँ';

  @override
  String get stockNothingToChoose => 'यहाँ चुनने को कोई स्टॉक नहीं है।';

  @override
  String get stockUsedFor => 'किस काम में, जैसे पहली मंज़िल की छत (वैकल्पिक)';

  @override
  String get stockWhatHappened => 'इसका क्या हुआ';

  @override
  String get stockCountNote => 'गिनती में अंतर क्यों है';

  @override
  String get stockSaved => 'स्टॉक सेव हो गया।';

  @override
  String get stockCountMatched => 'गिनती रिकॉर्ड से मिलती है। कुछ सुधारना नहीं।';

  @override
  String get stockSendHere => 'यहाँ स्टॉक भेजें';

  @override
  String get stockSendEverything => 'सब कुछ गोदाम में लौटाएँ';

  @override
  String get stockArrivingHere => 'यहाँ आ रहा है';

  @override
  String get stockLeavingHere => 'भेजा, पुष्टि बाकी';

  @override
  String get stockOnSite => 'साइट पर';

  @override
  String get stockInGodown => 'इस गोदाम में';

  @override
  String get stockUsedUp => 'इस्तेमाल हुआ या आगे भेजा';

  @override
  String get stockNothingHere => 'अभी यहाँ कुछ नहीं।';

  @override
  String get stockSiteEmpty => 'इस साइट पर अभी कोई स्टॉक नहीं';

  @override
  String get stockSiteEmptyBody => 'गोदाम से भेजा स्टॉक साइट के पुष्टि करने पर यहाँ दिखेगा।';

  @override
  String get godownEmpty => 'इस गोदाम में अभी कुछ नहीं';

  @override
  String stockReceivedTotal(String quantity) {
    return 'मिला $quantity';
  }

  @override
  String stockUsedTotal(String quantity) {
    return 'इस्तेमाल $quantity';
  }

  @override
  String stockSentOutTotal(String quantity) {
    return 'आगे भेजा $quantity';
  }

  @override
  String stockWastedTotal(String quantity) {
    return 'बर्बाद $quantity';
  }

  @override
  String stockWorth(String amount) {
    return 'कीमत $amount';
  }

  @override
  String get stockValueUsed => 'इस्तेमाल हुआ सामान';

  @override
  String get stockValueOnSite => 'अभी साइट पर';

  @override
  String get stockValueOnHand => 'स्टॉक की कीमत';

  @override
  String get stockHistory => 'इतिहास';

  @override
  String get stockToConfirm => 'पुष्टि बाकी';

  @override
  String get stockNothingToConfirm => 'आपकी पुष्टि के लिए कुछ बाकी नहीं।';

  @override
  String get stockNoEntries => 'अभी कोई स्टॉक एंट्री नहीं।';

  @override
  String get stockSearch => 'सामान खोजें';

  @override
  String get stockNoMaterials => 'अभी कोई सामान नहीं';

  @override
  String get stockNoMaterialsBody => 'जो सामान आप स्टॉक में रखते हैं उसे जोड़ें। कभी भी और जोड़ सकते हैं।';

  @override
  String get stockNoMatch => 'कोई सामान नहीं मिला।';

  @override
  String stockOnSitesTotal(String quantity) {
    return 'साइटों पर $quantity';
  }

  @override
  String get stockInGodowns => 'गोदामों में';

  @override
  String stockMinimum(String quantity) {
    return 'कम से कम $quantity';
  }

  @override
  String stockInTransitTotal(String quantity) {
    return '$quantity रास्ते में';
  }

  @override
  String stockAveragePrice(String price, String unit) {
    return 'औसत $price प्रति $unit';
  }

  @override
  String get stockNoneInGodowns => 'अभी गोदामों में नहीं।';

  @override
  String get stockAtSites => 'साइटों पर';

  @override
  String get stockNotAtSites => 'अभी साइटों पर नहीं।';

  @override
  String get stockLatest => 'ताज़ा';

  @override
  String get stockStaffUsageTitle => 'आज का सामान इस्तेमाल';

  @override
  String get stockUsageRecorded => 'दर्ज हुआ';

  @override
  String get stockUsageNotRecorded => 'अभी दर्ज नहीं';

  @override
  String get stockRecord => 'दर्ज करें';

  @override
  String get stockLeftTitle => 'इस साइट पर अभी भी स्टॉक है';

  @override
  String stockLeftMore(int count) {
    return 'और $count और';
  }

  @override
  String get stockLeftOnTheWay => 'कुछ स्टॉक इस साइट पर आ या जा रहा है।';

  @override
  String get stockLeftBody => 'पहले साइट के स्टॉक टैब से इसे गोदाम में लौटाएँ, या अभी साइट पूरी करें और बाद में देखें।';

  @override
  String get stockLeftComplete => 'फिर भी पूरा करें';

  @override
  String get godownNew => 'नया गोदाम';

  @override
  String get godownEdit => 'गोदाम बदलें';

  @override
  String get godownSaved => 'गोदाम सेव हो गया।';

  @override
  String get godownName => 'नाम';

  @override
  String get godownNameHint => 'जैसे मुख्य गोदाम';

  @override
  String get godownAddress => 'पता (वैकल्पिक)';

  @override
  String get godownActive => 'खुला';

  @override
  String get godownActiveHelper =>
      'बंद गोदाम में नया स्टॉक नहीं आता। इतिहास रहता है। बंद करने से पहले स्टॉक बाहर निकालें।';

  @override
  String get godownClosed => 'बंद';

  @override
  String get materialNew => 'नया सामान';

  @override
  String get materialEdit => 'सामान बदलें';

  @override
  String get materialSaved => 'सामान सेव हो गया।';

  @override
  String get materialName => 'नाम';

  @override
  String get materialNameHint => 'जैसे सीमेंट OPC 53';

  @override
  String get materialUnit => 'यूनिट';

  @override
  String get materialUnitHelper => 'इसकी गिनती कैसे होती है। स्टॉक दर्ज होने के बाद नहीं बदल सकते।';

  @override
  String get materialCategory => 'श्रेणी (वैकल्पिक)';

  @override
  String get materialCategoryHint => 'जैसे सीमेंट, स्टील';

  @override
  String get materialMinimum => 'गोदामों में कम से कम (वैकल्पिक)';

  @override
  String get materialMinimumHelper => 'सभी गोदाम मिलाकर इससे कम होने पर एडमिन को सूचना मिलती है।';

  @override
  String get materialActive => 'इस्तेमाल में';

  @override
  String get materialActiveHelper => 'बंद होने पर इसे गोदामों से खरीदा या भेजा नहीं जा सकता। इतिहास रहता है।';

  @override
  String get materialInactive => 'इस्तेमाल में नहीं';

  @override
  String get reportsStockOpening => 'शुरुआती';

  @override
  String get reportsStockReceived => 'मिला';

  @override
  String get reportsStockUsed => 'इस्तेमाल हुआ';

  @override
  String get reportsStockClosing => 'आखिरी';

  @override
  String get reportsStockSentOut => 'बाहर भेजा';

  @override
  String get reportsStockWasted => 'बर्बाद';

  @override
  String get reportsStockAdjusted => 'गिनती सुधार';

  @override
  String get reportsStockUsedValue => 'इस्तेमाल की कीमत';

  @override
  String get roleGodownManager => 'गोदाम मैनेजर';

  @override
  String get navRequests => 'अनुरोध';

  @override
  String get navStock => 'स्टॉक';

  @override
  String get signUpLink => 'COLLET VENTURES सेट करें (पहला एडमिन)';

  @override
  String get signUpTitle => 'COLLET VENTURES सेट करें';

  @override
  String get signUpIntro =>
      'पहला एडमिन खाता बनाएँ। इसके बाद एडमिन बाकी सबको (इंजीनियर, स्टाफ, गोदाम मैनेजर और दूसरे एडमिन) लोग से जोड़ते हैं।';

  @override
  String get signUpSubmit => 'एडमिन खाता बनाएँ';

  @override
  String get godownManagersTitle => 'गोदाम मैनेजर';

  @override
  String get godownManagersEmpty => 'अभी कोई गोदाम मैनेजर नहीं।';

  @override
  String get godownManagerNew => 'नया गोदाम मैनेजर';

  @override
  String get godownManagerEdit => 'गोदाम मैनेजर बदलें';

  @override
  String get adminsTitle => 'एडमिन';

  @override
  String get adminsEmpty => 'कोई एडमिन नहीं मिला।';

  @override
  String get adminNew => 'नया एडमिन';

  @override
  String get adminEdit => 'एडमिन बदलें';

  @override
  String get personGodowns => 'गोदाम';

  @override
  String get personGodownsHelper =>
      'वे इन गोदामों में स्टॉक खरीदते हैं, मंज़ूर अनुरोधों पर साइटों को भेजते हैं, और लौटे स्टॉक की पुष्टि करते हैं।';

  @override
  String get personNoGodowns => 'अभी कोई गोदाम नहीं';

  @override
  String godownManagedBy(String names) {
    return '$names देखते हैं';
  }

  @override
  String get godownNoManager => 'अभी कोई मैनेजर नहीं: यहाँ आने वाले सामान की पुष्टि एडमिन करते हैं।';

  @override
  String get godownsYours => 'आपके गोदाम';

  @override
  String get stockReturnTo => 'कहाँ लौटाएँ';

  @override
  String get stockSendSitesHint => 'साइटों को स्टॉक सिर्फ़ मंज़ूर सामान अनुरोध पर मिलता है: भेजने के लिए अनुरोध खोलें।';

  @override
  String get stockNoGodownsManager => 'आपको अभी कोई गोदाम नहीं दिया गया। अपने एडमिन से पूछें।';

  @override
  String get stockReturnsToConfirm => 'लौटे स्टॉक की पुष्टि';

  @override
  String get stockLowTitle => 'कम स्टॉक';

  @override
  String get stockLowSubtitle => 'सभी गोदाम मिलाकर, न्यूनतम से कम';

  @override
  String stockForRequest(String code) {
    return '$code के लिए';
  }

  @override
  String get requestsTitle => 'सामान अनुरोध';

  @override
  String get requestTitle => 'सामान अनुरोध';

  @override
  String get requestsAdminSubtitle => 'साइटें जो माँगें उसे मंज़ूर करें';

  @override
  String get requestsEngineerSubtitle => 'अपनी साइटों के लिए सामान माँगें';

  @override
  String requestsToApproveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मंज़ूरी का इंतज़ार',
      one: '1 मंज़ूरी का इंतज़ार',
    );
    return '$_temp0';
  }

  @override
  String get requestsToSend => 'भेजने वाले अनुरोध';

  @override
  String get requestsEmpty => 'यहाँ कोई सामान अनुरोध नहीं।';

  @override
  String get requestsEmptyManager => 'भेजने को कुछ नहीं। आपके गोदामों के मंज़ूर अनुरोध यहाँ दिखेंगे।';

  @override
  String get requestsOpenTitle => 'सामान अनुरोध';

  @override
  String get requestsAll => 'सभी अनुरोध';

  @override
  String get requestsNoneOpen => 'कोई खुला अनुरोध नहीं।';

  @override
  String get requestFilterOpen => 'खुले';

  @override
  String get requestFilterApproved => 'मंज़ूर';

  @override
  String get requestStagePending => 'मंज़ूरी का इंतज़ार';

  @override
  String get requestStageToSend => 'मंज़ूर · भेजना है';

  @override
  String get requestStagePartSent => 'कुछ भेजा';

  @override
  String get requestStageOnTheWay => 'रास्ते में';

  @override
  String get requestStageAtSite => 'साइट पर';

  @override
  String get requestStageRejected => 'नामंज़ूर';

  @override
  String get requestStageWithdrawn => 'वापस लिया';

  @override
  String get requestStageClosed => 'बंद';

  @override
  String requestAskedBy(String name, String date) {
    return '$name ने माँगा · $date';
  }

  @override
  String requestFromGodown(String godown) {
    return '$godown से';
  }

  @override
  String requestNeededBy(String date) {
    return '$date तक चाहिए';
  }

  @override
  String get requestSiteStock => 'साइट का स्टॉक';

  @override
  String get requestMaterial => 'सामान माँगें';

  @override
  String get requestNew => 'नया अनुरोध';

  @override
  String get requestNeededByOptional => 'कब तक चाहिए (वैकल्पिक)';

  @override
  String get requestQuantityNeeded => 'कितना चाहिए';

  @override
  String get requestWhatFor => 'किसलिए? (वैकल्पिक)';

  @override
  String get requestSubmit => 'अनुरोध भेजें';

  @override
  String requestSent(String code) {
    return '$code मंज़ूरी के लिए भेजा गया।';
  }

  @override
  String get requestApprove => 'मंज़ूर करें';

  @override
  String requestApproveTitle(String code) {
    return '$code मंज़ूर करें';
  }

  @override
  String requestApproveIntro(String site, String name) {
    return '$site ने यह माँगा ($name)। भेजने वाला गोदाम और हर सामान की मात्रा चुनें।';
  }

  @override
  String get requestSupplyFrom => 'किस गोदाम से भेजें';

  @override
  String get requestApprovedQuantities => 'मंज़ूर मात्रा';

  @override
  String get requestApproveZeroHint => 'जो सामान नहीं भेजना उसके लिए 0 डालें।';

  @override
  String get requestApprovedQuantity => 'मंज़ूर मात्रा';

  @override
  String requestInGodown(String quantity) {
    return 'गोदाम में: $quantity';
  }

  @override
  String get requestNoteForSite => 'साइट के लिए नोट (वैकल्पिक)';

  @override
  String get requestApproveSomething => 'कम से कम एक सामान मंज़ूर करें, या अनुरोध नामंज़ूर करें।';

  @override
  String requestApproved(String code) {
    return '$code मंज़ूर। गोदाम इसे भेजेगा।';
  }

  @override
  String get requestReject => 'नामंज़ूर करें';

  @override
  String get requestRejectTitle => 'यह अनुरोध नामंज़ूर करें?';

  @override
  String get requestRejectReason => 'क्यों? साइट यह देखेगी।';

  @override
  String requestRejected(String code) {
    return '$code नामंज़ूर।';
  }

  @override
  String requestRejectedBecause(String name, String reason) {
    return '$name ने नामंज़ूर किया: $reason';
  }

  @override
  String requestApprovedFrom(String name, String godown) {
    return '$name ने मंज़ूर किया · $godown से भेजा';
  }

  @override
  String get requestWithdraw => 'अनुरोध वापस लें';

  @override
  String requestWithdrawTitle(String code) {
    return '$code वापस लें?';
  }

  @override
  String get requestWithdrawBody => 'यह अभी मंज़ूर नहीं हुआ है। वापस लेने पर कुछ नहीं भेजा जाएगा।';

  @override
  String requestWithdrawn(String code) {
    return '$code वापस लिया गया।';
  }

  @override
  String get requestSendNow => 'सामान भेजें';

  @override
  String requestSendTitle(String code) {
    return '$code भेजें';
  }

  @override
  String get requestDeliveries => 'डिलीवरी और वापसी';

  @override
  String requestAsked(String quantity) {
    return 'माँगा $quantity';
  }

  @override
  String get requestNotSupplied => 'नहीं भेजा';

  @override
  String requestSentAmount(String quantity) {
    return 'भेजा $quantity';
  }

  @override
  String requestOnTheWayAmount(String quantity) {
    return '$quantity रास्ते में';
  }

  @override
  String requestArrivedAmount(String quantity) {
    return 'आया $quantity';
  }

  @override
  String requestLeftAmount(String quantity) {
    return '$quantity भेजना बाकी';
  }

  @override
  String get requestConfirmFirst => 'यह अनुरोध बंद करने से पहले रास्ते में आ रही डिलीवरी की पुष्टि करें।';

  @override
  String get requestClose => 'अनुरोध बंद करें';

  @override
  String requestCloseTitle(String code) {
    return '$code बंद करें';
  }

  @override
  String get requestCloseIntro => 'काम पूरा हो गया? बताएँ कि सब इस्तेमाल हुआ, या बचा हुआ गोदाम में लौटाएँ।';

  @override
  String get requestOutcomeAllUsed => 'सब इस्तेमाल हुआ';

  @override
  String requestOutcomeReturn(String godown) {
    return 'बचा हुआ $godown में लौटाएँ';
  }

  @override
  String get requestGoingBack => 'वापस जा रहा है';

  @override
  String get requestNothingToReturn => 'इस अनुरोध का कुछ भी साइट पर नहीं बचा।';

  @override
  String get requestReturnZeroHint => 'जो साइट पर रहेगा उसके लिए 0 डालें।';

  @override
  String get requestReturnSomething => 'जो वापस जा रहा है वह डालें, या \"सब इस्तेमाल हुआ\" चुनें।';

  @override
  String requestClosed(String code) {
    return '$code बंद।';
  }

  @override
  String requestClosedAllUsed(String name) {
    return '$name ने बंद किया: सब इस्तेमाल हुआ।';
  }

  @override
  String requestClosedLeftover(String name) {
    return '$name ने बंद किया: बचा हुआ गोदाम में लौटाया।';
  }

  @override
  String get attendanceOnLeave => 'छुट्टी पर';

  @override
  String get requestsMyTitle => 'मेरे अनुरोध';

  @override
  String get requestsSeeAll => 'सब देखें';

  @override
  String get requestsTabLeave => 'छुट्टी';

  @override
  String get requestsTabMoneyFood => 'पैसे और खाना';

  @override
  String get requestsTabMaterial => 'सामान';

  @override
  String get requestsNew => 'नया अनुरोध';

  @override
  String get requestsChooseKind => 'आपको क्या चाहिए?';

  @override
  String get requestKindLeave => 'छुट्टी';

  @override
  String get requestKindLeaveHint => 'काम से छुट्टी के दिन';

  @override
  String get requestKindMoney => 'पैसे';

  @override
  String get requestKindMoneyHint => 'मज़दूरी में से एडवांस';

  @override
  String get requestKindFood => 'खाना';

  @override
  String get requestKindFoodHint => 'अपने लिए खाना';

  @override
  String get requestKindMaterial => 'सामान';

  @override
  String get requestKindMaterialHint => 'अपनी साइट के लिए सामान';

  @override
  String get requestSendForApproval => 'मंज़ूरी के लिए भेजें';

  @override
  String requestSentForApproval(String code) {
    return '$code मंज़ूरी के लिए भेजा गया।';
  }

  @override
  String get requestAskedByLabel => 'किसने माँगा';

  @override
  String get requestAskedOn => 'कब माँगा';

  @override
  String get approvalPending => 'इंतज़ार';

  @override
  String get approvalApproved => 'मंज़ूर';

  @override
  String get approvalRejected => 'नामंज़ूर';

  @override
  String get approvalCancelled => 'वापस लिया';

  @override
  String approvalApprovedBy(String name) {
    return '$name ने मंज़ूर किया';
  }

  @override
  String approvalApprovedDone(String code) {
    return '$code मंज़ूर।';
  }

  @override
  String get approvalWithdrawnNote => 'माँगने वाले ने वापस लिया।';

  @override
  String approvalApproveTitle(String code) {
    return '$code मंज़ूर करें?';
  }

  @override
  String approvalRejectTitle(String code) {
    return '$code नामंज़ूर करें?';
  }

  @override
  String get approvalRejectReason => 'क्यों? माँगने वाला यह देखेगा।';

  @override
  String get approvalWithdrawBody => 'इसके बाद कोई इसे मंज़ूर नहीं कर पाएगा।';

  @override
  String get approvalsTitle => 'छुट्टी और अनुरोध';

  @override
  String get approvalsSubtitle => 'मंज़ूरी के लिए छुट्टी, पैसे और खाना';

  @override
  String approvalsWaitingCount(int count) {
    return '$count आपके इंतज़ार में';
  }

  @override
  String get approvalsWaitingForYou => 'आपके इंतज़ार में';

  @override
  String get approvalsEmpty => 'यहाँ कुछ नहीं।';

  @override
  String get myLeaveTitle => 'मेरी छुट्टी';

  @override
  String get leaveTitle => 'छुट्टी';

  @override
  String get leaveNewTitle => 'छुट्टी माँगें';

  @override
  String get leaveType => 'छुट्टी का प्रकार';

  @override
  String get leaveTypeSick => 'बीमारी';

  @override
  String get leaveTypeCasual => 'सामान्य';

  @override
  String get leaveTypeOther => 'अन्य';

  @override
  String get leaveFrom => 'पहला दिन';

  @override
  String get leaveTo => 'आखिरी दिन';

  @override
  String get leaveToBeforeFrom => 'आखिरी दिन पहले दिन से पहले नहीं हो सकता।';

  @override
  String get leaveReason => 'कारण';

  @override
  String get leaveWhen => 'कब';

  @override
  String leaveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count दिन', one: '1 दिन');
    return '$_temp0';
  }

  @override
  String get leaveEmpty => 'अभी कोई छुट्टी नहीं माँगी।';

  @override
  String get staffRequestTitle => 'अनुरोध';

  @override
  String get staffRequestsEmpty => 'अभी पैसे या खाना नहीं माँगा।';

  @override
  String get moneyNewTitle => 'पैसे माँगें';

  @override
  String get moneyAmount => 'रकम';

  @override
  String get moneyAmountHelper => 'मज़दूरी में से एडवांस';

  @override
  String moneyAdvance(String amount) {
    return '$amount एडवांस';
  }

  @override
  String get foodNewTitle => 'खाना माँगें';

  @override
  String get foodDay => 'दिन';

  @override
  String get foodMeal => 'खाना';

  @override
  String foodMealOn(String meal, String date) {
    return '$date को $meal';
  }

  @override
  String get mealBreakfast => 'नाश्ता';

  @override
  String get mealLunch => 'दोपहर का खाना';

  @override
  String get mealDinner => 'रात का खाना';

  @override
  String get vehiclesTitle => 'गाड़ियाँ';

  @override
  String get vehiclesSubtitle => 'कंपनी की बाइकें और किसके पास हैं';

  @override
  String vehiclesRepairWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मरम्मत अनुरोध बाकी',
      one: '1 मरम्मत अनुरोध बाकी',
    );
    return '$_temp0';
  }

  @override
  String get vehiclesSearch => 'गाड़ी या व्यक्ति खोजें';

  @override
  String get vehiclesFilterGiven => 'दी गई';

  @override
  String get vehiclesFilterFree => 'खाली';

  @override
  String get vehiclesEmpty => 'यहाँ कोई गाड़ी नहीं।';

  @override
  String get vehicleTitle => 'गाड़ी';

  @override
  String get vehicleNewTitle => 'गाड़ी जोड़ें';

  @override
  String get vehicleEditTitle => 'गाड़ी बदलें';

  @override
  String get vehicleType => 'गाड़ी का प्रकार';

  @override
  String get vehicleTypeBike => 'बाइक';

  @override
  String get vehicleTypeScooter => 'स्कूटर';

  @override
  String get vehicleTypeCar => 'कार';

  @override
  String get vehicleTypeVan => 'वैन';

  @override
  String get vehicleTypeOther => 'अन्य';

  @override
  String get vehicleRegistration => 'रजिस्ट्रेशन नंबर';

  @override
  String get vehicleRegistrationHelper => 'जैसा नंबर प्लेट पर है';

  @override
  String get vehicleMakeModel => 'कंपनी और मॉडल';

  @override
  String get vehicleMakeModelHelper => 'जैसे हीरो स्प्लेंडर प्लस';

  @override
  String get vehicleSave => 'गाड़ी सेव करें';

  @override
  String vehicleSaved(String code) {
    return '$code सेव हो गई';
  }

  @override
  String vehicleWith(String name) {
    return '$name के पास';
  }

  @override
  String get vehicleFree => 'किसी के पास नहीं';

  @override
  String get vehicleOutOfUse => 'इस्तेमाल से बाहर';

  @override
  String get vehicleHolder => 'किसके पास';

  @override
  String vehicleSince(String date) {
    return '$date से';
  }

  @override
  String get vehicleGive => 'किसी को दें';

  @override
  String vehicleGiveTitle(String vehicle) {
    return '$vehicle दें';
  }

  @override
  String vehicleGiveToTitle(String name) {
    return '$name को गाड़ी दें';
  }

  @override
  String get vehicleGiveTo => 'किसे दें';

  @override
  String get vehicleChoose => 'गाड़ी';

  @override
  String get vehicleGivenOn => 'देने की तारीख';

  @override
  String get vehicleNoFree => 'कोई खाली गाड़ी नहीं। नई जोड़ें, या पहले कोई वापस लें।';

  @override
  String get vehicleGiveSave => 'गाड़ी दें';

  @override
  String vehicleGivenTo(String vehicle, String name) {
    return '$vehicle $name को दी गई';
  }

  @override
  String get vehicleTakeBack => 'वापस लें';

  @override
  String vehicleTakeBackTitle(String vehicle) {
    return '$vehicle वापस लें';
  }

  @override
  String vehicleTakeBackFrom(String name) {
    return '$name से';
  }

  @override
  String get vehicleReturnedOn => 'वापसी की तारीख';

  @override
  String vehicleTakenBack(String vehicle) {
    return '$vehicle वापस ली गई';
  }

  @override
  String get vehicleHistory => 'किसके पास रही';

  @override
  String get vehicleHistoryEmpty => 'अभी किसी को नहीं दी गई।';

  @override
  String vehicleHistoryRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String vehicleHistoryNow(String from) {
    return '$from – अब तक';
  }

  @override
  String get vehicleMarkOutOfUse => 'इस्तेमाल से बाहर करें';

  @override
  String vehicleMarkOutOfUseTitle(String vehicle) {
    return '$vehicle को इस्तेमाल से बाहर करें?';
  }

  @override
  String get vehicleMarkOutOfUseBody => 'इसे अब किसी को नहीं दिया जा सकेगा। इसका इतिहास रहेगा।';

  @override
  String get vehicleBringBack => 'फिर इस्तेमाल में लाएँ';

  @override
  String vehicleMarkedOutOfUse(String vehicle) {
    return '$vehicle इस्तेमाल से बाहर है';
  }

  @override
  String vehicleBackInUse(String vehicle) {
    return '$vehicle फिर इस्तेमाल में है';
  }

  @override
  String get vehicleRepairs => 'मरम्मत के पैसे';

  @override
  String get vehicleRepairsEmpty => 'मरम्मत के पैसे नहीं माँगे गए।';

  @override
  String get myVehicleTitle => 'मेरी गाड़ी';

  @override
  String get repairTitle => 'मरम्मत के पैसे';

  @override
  String get repairAsk => 'मरम्मत के पैसे माँगें';

  @override
  String get repairAmount => 'रकम';

  @override
  String get repairAmountHelper => 'मरम्मत में कितना खर्च होगा';

  @override
  String get repairWhat => 'क्या ठीक करना है?';

  @override
  String repairMoney(String amount) {
    return 'मरम्मत के लिए $amount';
  }

  @override
  String get repairMine => 'मेरे मरम्मत अनुरोध';

  @override
  String get repairNoVehicle => 'अभी आपके पास कंपनी की गाड़ी नहीं है।';

  @override
  String get requestsTabRepair => 'बाइक मरम्मत';

  @override
  String get requestKindRepair => 'बाइक मरम्मत';

  @override
  String get requestKindRepairHint => 'कंपनी की गाड़ी ठीक कराने के पैसे';

  @override
  String get personVehicle => 'कंपनी की गाड़ी';

  @override
  String get personNoVehicle => 'कंपनी की गाड़ी नहीं';

  @override
  String get personGiveVehicle => 'गाड़ी दें';

  @override
  String get approvalsSubtitleAdmin => 'मंज़ूरी के लिए छुट्टी, पैसे, खाना और बाइक मरम्मत';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get localStaffAdd => 'लोकल मज़दूर जोड़ें';

  @override
  String get localStaffAddHint => 'बिना ऐप वाले मज़दूरों के लिए। उनकी हाज़िरी आप यहाँ लगाएँगे।';

  @override
  String localStaffAdded(String name) {
    return '$name साइट में जोड़े गए।';
  }

  @override
  String get localStaffNoApp => 'ऐप नहीं';

  @override
  String get localStaffRemove => 'साइट से हटाएँ';

  @override
  String localStaffRemoveTitle(String name) {
    return '$name को हटाएँ?';
  }

  @override
  String get localStaffRemoveMessage => 'वे अब इस साइट पर नहीं रहेंगे।';

  @override
  String localStaffRemoved(String name) {
    return '$name को साइट से हटा दिया गया।';
  }

  @override
  String get localStaffMarkedBy => 'ऐप नहीं: हाज़िरी इंजीनियर लगाते हैं।';

  @override
  String get attendanceMark => 'हाज़िरी लगाएँ';

  @override
  String get attendanceSaved => 'हाज़िरी सेव हो गई।';

  @override
  String get staffRequestFor => 'किसके लिए';

  @override
  String get staffRequestForMe => 'मेरे लिए';

  @override
  String get staffRequestSite => 'साइट';

  @override
  String staffRequestAskedBy(String name) {
    return '$name ने माँगा';
  }

  @override
  String get requestKindMoneyHintEngineer => 'आपके या आपकी साइट के मज़दूर के लिए एडवांस';

  @override
  String get requestKindFoodHintEngineer => 'आपके या आपकी साइट के मज़दूर के लिए खाना';

  @override
  String get slotCheckIn => 'चेक इन';

  @override
  String get slotCheckOut => 'चेक आउट';

  @override
  String get shiftPhotosTitle => 'चेक इन और चेक आउट की फ़ोटो';

  @override
  String get shiftPhotoWhenCheckIn => 'चेक इन करते समय ली जाती है।';

  @override
  String get shiftPhotoWhenCheckOut => 'चेक आउट करते समय ली जाती है।';

  @override
  String get shiftPhotoNotSent => 'फ़ोटो नहीं भेजी गई। कृपया अभी लें।';

  @override
  String get shiftNoteLabel => 'नोट (वैकल्पिक)';

  @override
  String get shiftChooseSite => 'अभी आप किस साइट पर काम कर रहे हैं?';

  @override
  String get shiftChooseSiteRequired => 'पहले साइट चुनें।';

  @override
  String get shiftSendPhoto => 'फ़ोटो भेजें';

  @override
  String get shiftPhotoNeeded => 'चेक इन या चेक आउट के लिए फ़ोटो लें।';

  @override
  String get staffYourSites => 'आपकी साइटें';

  @override
  String get attendanceSinceYesterday => 'कल से (रात का काम)';

  @override
  String get personAddSite => 'एक और साइट जोड़ें';

  @override
  String attendanceAtSite(String site) {
    return '$site पर';
  }

  @override
  String boardElsewhere(String site) {
    return 'आज $site पर';
  }
}
