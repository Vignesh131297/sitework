// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'COLLET VENTURES';

  @override
  String get appTagline => 'சைட் வேலை, நேரத்தில் பதிவு.';

  @override
  String get commonOk => 'சரி';

  @override
  String get commonCancel => 'ரத்து செய்';

  @override
  String get commonRetry => 'மீண்டும் முயற்சி செய்';

  @override
  String get loginIdentifierLabel => 'மொபைல் எண் அல்லது இ-மெயில்';

  @override
  String get loginIdentifierRequired => 'உங்கள் மொபைல் எண் அல்லது இ-மெயிலை உள்ளிடவும்.';

  @override
  String get loginPasswordLabel => 'கடவுச்சொல்';

  @override
  String get loginPasswordRequired => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String get loginShowPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get loginHidePassword => 'கடவுச்சொல்லை மறை';

  @override
  String get loginSubmit => 'உள்நுழை';

  @override
  String get loginForgotPassword => 'கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get loginSessionEnded => 'உங்கள் அமர்வு முடிந்தது. மீண்டும் உள்நுழையவும்.';

  @override
  String get loginDevQuickSignIn => 'விரைவு உள்நுழைவு (டெவலப்மென்ட் பில்ட்)';

  @override
  String get forgotTitle => 'கடவுச்சொல் மறந்துவிட்டது';

  @override
  String get forgotBody =>
      'நீங்கள் உள்நுழையும் மொபைல் எண் அல்லது இ-மெயிலை உள்ளிடவும். உங்கள் கணக்கில் இ-மெயில் இருந்தால், அதற்கு 6 இலக்க குறியீட்டை அனுப்புவோம்.';

  @override
  String get forgotSend => 'குறியீட்டை அனுப்பு';

  @override
  String get forgotSendAgain => 'புதிய குறியீட்டை அனுப்பு';

  @override
  String get forgotHaveCode => 'என்னிடம் குறியீடு உள்ளது';

  @override
  String get resetTitle => 'கடவுச்சொல்லை மீட்டமை';

  @override
  String get resetCodeLabel => '6 இலக்க குறியீடு';

  @override
  String get resetCodeInvalid => 'இ-மெயிலில் வந்த 6 இலக்க குறியீட்டை உள்ளிடவும்.';

  @override
  String get resetSubmit => 'புதிய கடவுச்சொல்லை அமை';

  @override
  String get resetDone => 'கடவுச்சொல் மாற்றப்பட்டது. புதிய கடவுச்சொல்லுடன் உள்நுழையவும்.';

  @override
  String get changePasswordTitle => 'கடவுச்சொல்லை மாற்று';

  @override
  String get changePasswordForcedBody =>
      'உங்கள் அட்மின் தற்காலிக கடவுச்சொல் கொடுத்துள்ளார். தொடர உங்கள் சொந்த கடவுச்சொல்லைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get temporaryPasswordLabel => 'தற்காலிக கடவுச்சொல்';

  @override
  String get currentPasswordLabel => 'தற்போதைய கடவுச்சொல்';

  @override
  String get newPasswordLabel => 'புதிய கடவுச்சொல்';

  @override
  String get confirmPasswordLabel => 'புதிய கடவுச்சொல்லை உறுதிப்படுத்து';

  @override
  String get passwordHelper => 'குறைந்தது 8 எழுத்துகள், எழுத்துகளும் எண்களும் சேர்த்து.';

  @override
  String get passwordTooShort => 'குறைந்தது 8 எழுத்துகள் பயன்படுத்தவும்.';

  @override
  String get passwordNeedsLettersAndNumbers => 'எழுத்துகளும் எண்களும் இரண்டும் பயன்படுத்தவும்.';

  @override
  String get passwordsDontMatch => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String get changePasswordSubmit => 'கடவுச்சொல்லைச் சேமி';

  @override
  String get changePasswordDone => 'உங்கள் கடவுச்சொல் மாற்றப்பட்டது.';

  @override
  String get roleAdmin => 'அட்மின்';

  @override
  String get roleEngineer => 'இன்ஜினியர்';

  @override
  String get roleStaff => 'ஸ்டாஃப்';

  @override
  String get serverChecking => 'சர்வரைச் சரிபார்க்கிறது…';

  @override
  String get serverConnected => 'சர்வர் இணைக்கப்பட்டது';

  @override
  String get serverUnreachable => 'சர்வரை அணுக முடியவில்லை';

  @override
  String serverDetails(String environment, String version, String time) {
    return '$environment · v$version · சர்வர் நேரம் $time';
  }

  @override
  String get navDashboard => 'டாஷ்போர்டு';

  @override
  String get navSites => 'சைட்கள்';

  @override
  String get navPayments => 'பணம் வரவு';

  @override
  String get navPeople => 'நபர்கள்';

  @override
  String get navAlerts => 'அறிவிப்புகள்';

  @override
  String get navUpdates => 'அப்டேட்கள்';

  @override
  String get navIssues => 'பிரச்சனைகள்';

  @override
  String get navHome => 'முகப்பு';

  @override
  String get navAttendance => 'வருகை';

  @override
  String get navHistory => 'வரலாறு';

  @override
  String get navProfile => 'சுயவிவரம்';

  @override
  String get screenNotifications => 'அறிவிப்புகள்';

  @override
  String get profileTitle => 'சுயவிவரம்';

  @override
  String get profilePhone => 'மொபைல்';

  @override
  String get profileEmail => 'இ-மெயில்';

  @override
  String get profileEmployeeId => 'பணியாளர் ID';

  @override
  String get profileSite => 'சைட்';

  @override
  String get profileEngineer => 'இன்ஜினியர்';

  @override
  String get profileSites => 'உங்கள் சைட்கள்';

  @override
  String get profileChangePassword => 'கடவுச்சொல்லை மாற்று';

  @override
  String get profileServerSection => 'சர்வர்';

  @override
  String get profileSignOut => 'வெளியேறு';

  @override
  String get profileSignOutConfirmTitle => 'வெளியேறவா?';

  @override
  String get profileSignOutConfirmBody => 'ஆப்பைப் பயன்படுத்த மீண்டும் உள்நுழைய வேண்டும்.';

  @override
  String get errorOffline => 'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள். இணைய இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get errorTimeout => 'சர்வர் பதிலளிக்க அதிக நேரம் எடுக்கிறது. மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get errorSessionExpired => 'உங்கள் அமர்வு முடிந்தது. மீண்டும் உள்நுழையவும்.';

  @override
  String get errorForbidden => 'இதைச் செய்ய உங்களுக்கு அனுமதி இல்லை.';

  @override
  String get errorNotFound => 'நீங்கள் தேடியது கிடைக்கவில்லை.';

  @override
  String get errorRateLimited => 'அதிக முயற்சிகள். சிறிது நேரம் கழித்து மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get errorServiceUnavailable => 'சேவை தற்போது கிடைக்கவில்லை. சிறிது நேரத்தில் மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get errorServer => 'எங்கள் பக்கம் ஏதோ தவறு நடந்தது. மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get errorBadRequest => 'இந்தக் கோரிக்கையில் ஏதோ தவறு இருந்தது. மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get errorFileTooLarge => 'கோப்பு மிகப் பெரியது.';

  @override
  String get errorUnexpected => 'எதிர்பாராத ஒன்று நடந்தது. மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get commonSave => 'சேமி';

  @override
  String get commonEdit => 'திருத்து';

  @override
  String get commonAdd => 'சேர்';

  @override
  String get commonCopy => 'நகலெடு';

  @override
  String get commonCopied => 'நகலெடுக்கப்பட்டது';

  @override
  String get commonAll => 'அனைத்தும்';

  @override
  String get commonMore => 'மேலும்';

  @override
  String get commonNone => 'எதுவும் இல்லை';

  @override
  String get commonActive => 'செயலில்';

  @override
  String get commonInactive => 'செயலில் இல்லை';

  @override
  String get commonCall => 'அழை';

  @override
  String get commonOpenMap => 'மேப்பில் திற';

  @override
  String get commonOpenSettings => 'அமைப்புகளைத் திற';

  @override
  String get validationRequired => 'தேவை';

  @override
  String get validationQuantity => 'அளவை உள்ளிடவும், எ.கா. 60 அல்லது 12.5.';

  @override
  String get validationAmount => 'தொகையை உள்ளிடவும், எ.கா. 1500000';

  @override
  String get validationPhone => '10 இலக்க மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get validationEmail => 'சரியான இ-மெயில் முகவரியை உள்ளிடவும்';

  @override
  String get validationNumber => 'ஒரு எண்ணை உள்ளிடவும்';

  @override
  String validationRange(int min, int max) {
    return '$min முதல் $max வரையிலான மதிப்பை உள்ளிடவும்';
  }

  @override
  String get siteStatusNotStarted => 'தொடங்கவில்லை';

  @override
  String get siteStatusInProgress => 'நடந்து வருகிறது';

  @override
  String get siteStatusOnHold => 'நிறுத்தி வைக்கப்பட்டது';

  @override
  String get siteStatusCompleted => 'முடிந்தது';

  @override
  String get designationMason => 'கொத்தனார்';

  @override
  String get designationHelper => 'சித்தாள்';

  @override
  String get designationElectrician => 'எலக்ட்ரீஷியன்';

  @override
  String get designationCarpenter => 'தச்சர்';

  @override
  String get designationPlumber => 'பிளம்பர்';

  @override
  String get designationSupervisor => 'மேஸ்திரி';

  @override
  String get designationPainter => 'பெயிண்டர்';

  @override
  String get designationGeneralWorker => 'பொது வேலையாள்';

  @override
  String get milestonePaid => 'செலுத்தப்பட்டது';

  @override
  String get milestonePartiallyPaid => 'பகுதி செலுத்தப்பட்டது';

  @override
  String get milestonePending => 'நிலுவையில்';

  @override
  String get milestoneOverdue => 'தாமதம்';

  @override
  String get slotMorning => 'காலை';

  @override
  String get slotAfternoon => 'மதியம்';

  @override
  String get slotEvening => 'மாலை';

  @override
  String get slotStateUpcoming => 'வரவிருக்கிறது';

  @override
  String get slotStatePending => 'நிலுவையில்';

  @override
  String get slotStateSubmitted => 'அனுப்பப்பட்டது';

  @override
  String get slotStateMissing => 'விடுபட்டது';

  @override
  String get slotStateNotExpected => 'தேவையில்லை';

  @override
  String get attendancePresent => 'வருகை';

  @override
  String get attendanceLate => 'தாமதம்';

  @override
  String get attendanceHalfDay => 'அரை நாள்';

  @override
  String get attendanceAbsent => 'வரவில்லை';

  @override
  String get priorityLow => 'குறைவு';

  @override
  String get priorityMedium => 'நடுத்தரம்';

  @override
  String get priorityHigh => 'அதிகம்';

  @override
  String get priorityCritical => 'மிக அவசரம்';

  @override
  String get issueStatusOpen => 'திறந்துள்ளது';

  @override
  String get issueStatusInProgress => 'நடந்து வருகிறது';

  @override
  String get issueStatusResolved => 'தீர்க்கப்பட்டது';

  @override
  String dashboardHoliday(String name) {
    return 'இன்று விடுமுறை ($name). அப்டேட்கள் தேவையில்லை.';
  }

  @override
  String get dashboardDayOff => 'இன்று வேலை நாள் இல்லை. அப்டேட்கள் தேவையில்லை.';

  @override
  String get statActiveSites => 'செயலில் உள்ள சைட்கள்';

  @override
  String get statClients => 'கிளையண்ட்கள்';

  @override
  String get statEngineers => 'இன்ஜினியர்கள்';

  @override
  String get statStaff => 'ஸ்டாஃப்';

  @override
  String get paymentsTitle => 'பணம் வரவு';

  @override
  String get paymentsContract => 'ஒப்பந்தத் தொகை';

  @override
  String get paymentsReceived => 'பெறப்பட்டது';

  @override
  String get paymentsPending => 'நிலுவை';

  @override
  String get paymentsOverdue => 'தாமதம்';

  @override
  String paymentsOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count தவணைகள்', one: '1 தவணை');
    return '$_temp0';
  }

  @override
  String get todayUpdatesTitle => 'இன்றைய அப்டேட்கள்';

  @override
  String updatesSubmittedOf(int submitted, int expected) {
    return '$expected இல் $submitted அனுப்பப்பட்டன';
  }

  @override
  String updatesMissing(int count) {
    return 'விடுபட்டவை $count';
  }

  @override
  String updatesPending(int count) {
    return 'நிலுவை $count';
  }

  @override
  String updatesUpcoming(int count) {
    return 'வரவிருப்பவை $count';
  }

  @override
  String updatesNotCheckedIn(int count) {
    return 'செக்-இன் இல்லை $count';
  }

  @override
  String get issuesOpen => 'திறந்த பிரச்சனைகள்';

  @override
  String issuesCritical(int count) {
    return '$count மிக அவசரம்';
  }

  @override
  String get attentionTitle => 'கவனிக்க வேண்டியவை';

  @override
  String get attentionNothing => 'இப்போது கவனிக்க எதுவும் இல்லை.';

  @override
  String attentionMissing(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அப்டேட்கள் விடுபட்டன',
      one: '1 அப்டேட் விடுபட்டது',
    );
    return '$_temp0: $names';
  }

  @override
  String attentionNotCheckedIn(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count நபர்கள்', one: '1 நபர்');
    return '$_temp0 செக்-இன் செய்யவில்லை: $names';
  }

  @override
  String attentionOverdue(String title, String amount, String date) {
    return 'தாமதம்: $title, $amount $date முதல்';
  }

  @override
  String attentionCritical(String title) {
    return 'மிக அவசர பிரச்சனை: $title';
  }

  @override
  String get siteActivityTitle => 'இன்றைய சைட் செயல்பாடு';

  @override
  String siteActivityLast(String time) {
    return 'கடைசி செயல்பாடு $time';
  }

  @override
  String get siteActivityNone => 'இன்னும் செயல்பாடு இல்லை';

  @override
  String staffCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஸ்டாஃப்',
      one: '1 ஸ்டாஃப்',
      zero: 'ஸ்டாஃப் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get siteNoEngineer => 'இன்ஜினியர் நியமிக்கப்படவில்லை';

  @override
  String get sitesTitle => 'சைட்கள்';

  @override
  String get clientsTitle => 'கிளையண்ட்கள்';

  @override
  String get sitesSearch => 'சைட்களைத் தேடு';

  @override
  String get clientsSearch => 'கிளையண்ட்களைத் தேடு';

  @override
  String get sitesEmpty => 'சைட்கள் எதுவும் இல்லை.';

  @override
  String get clientsEmpty => 'கிளையண்ட்கள் எதுவும் இல்லை.';

  @override
  String get siteNew => 'புதிய சைட்';

  @override
  String get siteEdit => 'சைட்டைத் திருத்து';

  @override
  String get clientNew => 'புதிய கிளையண்ட்';

  @override
  String get clientEdit => 'கிளையண்டைத் திருத்து';

  @override
  String get siteTabOverview => 'விவரம்';

  @override
  String get siteTabTeam => 'குழு';

  @override
  String get siteTabPayments => 'பணம் வரவு';

  @override
  String get siteTabUpdates => 'அப்டேட்கள்';

  @override
  String get siteTabIssues => 'பிரச்சனைகள்';

  @override
  String get siteTabStock => 'ஸ்டாக்';

  @override
  String siteProgress(int percent) {
    return 'முன்னேற்றம் $percent%';
  }

  @override
  String get siteClient => 'கிளையண்ட்';

  @override
  String get siteContact => 'சைட் தொடர்பு';

  @override
  String get siteAddress => 'முகவரி';

  @override
  String get siteStart => 'தொடக்கத் தேதி';

  @override
  String get siteExpectedCompletion => 'முடிவு எதிர்பார்ப்பு தேதி';

  @override
  String get siteLocation => 'இடம்';

  @override
  String siteGeofence(int meters) {
    return '$meters மீ. க்குள் உள்ள அப்டேட்கள் சைட்டில் உள்ளதாகக் கணக்கிடப்படும்';
  }

  @override
  String get siteEngineers => 'இன்ஜினியர்கள்';

  @override
  String get siteStaff => 'ஸ்டாஃப்';

  @override
  String get siteManageEngineers => 'இன்ஜினியர்களை மாற்று';

  @override
  String get siteAssignStaff => 'ஸ்டாஃப் சேர்';

  @override
  String get siteNoStaff => 'இன்னும் ஸ்டாஃப் நியமிக்கப்படவில்லை.';

  @override
  String get siteNoEngineers => 'இன்னும் இன்ஜினியர் நியமிக்கப்படவில்லை.';

  @override
  String siteOpenIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count திறந்த பிரச்சனைகள்',
      one: '1 திறந்த பிரச்சனை',
      zero: 'திறந்த பிரச்சனை இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get fieldSiteName => 'சைட் பெயர்';

  @override
  String get fieldSiteCode => 'சைட் ID';

  @override
  String get fieldCodeHelper => 'அடுத்த எண்ணைப் பயன்படுத்த காலியாக விடவும்';

  @override
  String get fieldClient => 'கிளையண்ட்';

  @override
  String get fieldContactName => 'தொடர்பு பெயர்';

  @override
  String get fieldContactPhone => 'தொடர்பு ஃபோன்';

  @override
  String get fieldAddress => 'முகவரி';

  @override
  String get fieldStartDate => 'தொடக்கத் தேதி';

  @override
  String get fieldExpectedCompletion => 'முடிவு எதிர்பார்ப்பு தேதி';

  @override
  String get fieldContractAmount => 'ஒப்பந்தத் தொகை';

  @override
  String get fieldStatus => 'நிலை';

  @override
  String get fieldProgress => 'முன்னேற்றம் (%)';

  @override
  String get fieldLatitude => 'அட்சரேகை';

  @override
  String get fieldLongitude => 'தீர்க்கரேகை';

  @override
  String get fieldGeofence => 'சைட் சுற்றளவு (மீட்டர்)';

  @override
  String get useCurrentLocation => 'என் தற்போதைய இடத்தைப் பயன்படுத்து';

  @override
  String get fieldEngineers => 'இன்ஜினியர்கள்';

  @override
  String get fieldName => 'பெயர்';

  @override
  String get fieldCompany => 'நிறுவனம்';

  @override
  String get fieldPhone => 'மொபைல் எண்';

  @override
  String get fieldEmail => 'இ-மெயில்';

  @override
  String get fieldNotes => 'குறிப்புகள்';

  @override
  String get fieldEmployeeCode => 'பணியாளர் ID';

  @override
  String get fieldJoiningDate => 'சேர்ந்த தேதி';

  @override
  String get fieldDesignation => 'பணி';

  @override
  String get fieldSite => 'சைட்';

  @override
  String get fieldEngineer => 'இன்ஜினியர்';

  @override
  String get siteSaved => 'சைட் சேமிக்கப்பட்டது.';

  @override
  String get clientSaved => 'கிளையண்ட் சேமிக்கப்பட்டது.';

  @override
  String get personSaved => 'சேமிக்கப்பட்டது.';

  @override
  String get locationServiceOff => 'லொகேஷனை (GPS) ஆன் செய்து மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get locationPermissionDenied => 'இதற்கு லொகேஷன் அனுமதியை வழங்கவும்.';

  @override
  String get locationPermissionForever => 'லொகேஷன் அனுமதி தடுக்கப்பட்டுள்ளது. அமைப்புகளில் அனுமதிக்கவும்.';

  @override
  String get locationNoFix =>
      'உங்கள் இடத்தைக் கண்டறிய முடியவில்லை. திறந்த இடத்திற்குச் சென்று மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get clientSites => 'சைட்கள்';

  @override
  String get clientNoSites => 'இந்த கிளையண்டுக்கு இன்னும் சைட் இல்லை.';

  @override
  String get peopleTitle => 'நபர்கள்';

  @override
  String get engineersTitle => 'இன்ஜினியர்கள்';

  @override
  String get staffTitle => 'ஸ்டாஃப்';

  @override
  String get peopleSearch => 'பெயர், ஃபோன் அல்லது ID மூலம் தேடு';

  @override
  String get engineersEmpty => 'இன்ஜினியர்கள் எதுவும் இல்லை.';

  @override
  String get staffEmpty => 'ஸ்டாஃப் எதுவும் இல்லை.';

  @override
  String get engineerNew => 'புதிய இன்ஜினியர்';

  @override
  String get staffNew => 'புதிய ஸ்டாஃப்';

  @override
  String get filterActive => 'செயலில்';

  @override
  String get filterInactive => 'செயலில் இல்லை';

  @override
  String get filterUnassigned => 'சைட் இல்லாதவர்';

  @override
  String get personLastSignIn => 'கடைசி உள்நுழைவு';

  @override
  String get personNeverSignedIn => 'ஒருபோதும் உள்நுழையவில்லை';

  @override
  String get personPasswordPending => 'அடுத்த உள்நுழைவில் சொந்த கடவுச்சொல் அமைக்க வேண்டும்';

  @override
  String get personSites => 'சைட்கள்';

  @override
  String get personSupervises => 'மேற்பார்வையில்';

  @override
  String get personAssignment => 'சைட்கள் மற்றும் இன்ஜினியர்கள்';

  @override
  String get personNotAssigned => 'சைட்டில் நியமிக்கப்படவில்லை';

  @override
  String get personAssign => 'சைட்டில் நியமி';

  @override
  String get personChangeAssignment => 'சைட்டை மாற்று';

  @override
  String get personUnassign => 'சைட்டிலிருந்து நீக்கு';

  @override
  String personUnassignConfirm(String name, String site) {
    return '$name ஐ $site இலிருந்து நீக்கவா?';
  }

  @override
  String get personResetPassword => 'கடவுச்சொல்லை மீட்டமை';

  @override
  String get personResetConfirmTitle => 'கடவுச்சொல்லை மீட்டமைக்கவா?';

  @override
  String personResetConfirmBody(String name) {
    return '$name வெளியேற்றப்படுவார்; தற்காலிக கடவுச்சொல்லுடன் உள்நுழைந்து புதியதைத் தேர்ந்தெடுக்க வேண்டும்.';
  }

  @override
  String get personDeactivate => 'செயலிழக்கச் செய்';

  @override
  String get personActivate => 'செயல்படுத்து';

  @override
  String personDeactivateConfirmTitle(String name) {
    return '$name ஐ செயலிழக்கச் செய்யவா?';
  }

  @override
  String get personDeactivateConfirmBody =>
      'அவர் வெளியேற்றப்பட்டு சைட்களிலிருந்து நீக்கப்படுவார். வரலாறு வைக்கப்படும்.';

  @override
  String get tempPasswordTitle => 'தற்காலிக கடவுச்சொல்';

  @override
  String tempPasswordBody(String name) {
    return 'இந்தக் கடவுச்சொல்லை $name க்குக் கொடுக்கவும். உள்நுழையும்போது அவர் சொந்த கடவுச்சொல்லைத் தேர்ந்தெடுப்பார்.';
  }

  @override
  String assignTitle(String name) {
    return '$name ஐ நியமி';
  }

  @override
  String get assignNoEngineers => 'இந்த சைட்டில் இன்னும் இன்ஜினியர் இல்லை. முதலில் ஒருவரைச் சேர்க்கவும்.';

  @override
  String get assignSave => 'நியமி';

  @override
  String siteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சைட்கள்',
      one: '1 சைட்',
      zero: 'சைட் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String assignStaffToSite(String site) {
    return '$site இல் ஸ்டாஃப் சேர்';
  }

  @override
  String get fieldStaffMember => 'ஸ்டாஃப் உறுப்பினர்';

  @override
  String get assignNoUnassignedStaff =>
      'அனைவரும் ஏற்கனவே இந்த சைட்டில் உள்ளனர். நபர்கள் பகுதியில் புதிய ஸ்டாஃப் சேர்க்கவும்.';

  @override
  String get engineerEdit => 'இன்ஜினியரைத் திருத்து';

  @override
  String get staffEdit => 'ஸ்டாஃப் விவரம் திருத்து';

  @override
  String get personNoSites => 'எந்த சைட்டிலும் நியமிக்கப்படவில்லை.';

  @override
  String get personSupervisesNone => 'இன்னும் ஸ்டாஃப் யாரும் இல்லை.';

  @override
  String personActivated(String name) {
    return '$name மீண்டும் செயலில் உள்ளார்.';
  }

  @override
  String personDeactivated(String name) {
    return '$name செயலிழக்கச் செய்யப்பட்டார்.';
  }

  @override
  String get personInactiveBanner => 'இந்தக் கணக்கு செயலில் இல்லை. உள்நுழைய முடியாது.';

  @override
  String get filterDesignation => 'பணி';

  @override
  String get personInitialSitesHelper => 'விருப்பத்தேர்வு. பின்னர் ஒவ்வொரு சைட்டின் குழு டேபில் மாற்றலாம்.';

  @override
  String get personInitialAssignment => 'இப்போது சைட்டில் நியமி (விருப்பம்)';

  @override
  String get siteLocationHelp => 'அப்டேட் அனுப்பும்போது ஸ்டாஃப் சைட்டில் உள்ளாரா என்று சரிபார்க்க.';

  @override
  String get validationCompletionBeforeStart => 'தொடக்கத் தேதியன்றோ அதற்குப் பிறகோ இருக்க வேண்டும்';

  @override
  String get siteNoMilestones => 'இன்னும் கட்டணத் தவணைகள் இல்லை.';

  @override
  String milestoneDue(String date) {
    return '$date க்குள்';
  }

  @override
  String milestonePaidOf(String paid, String amount) {
    return '$amount இல் $paid செலுத்தப்பட்டது';
  }

  @override
  String get siteEngineersSaved => 'இன்ஜினியர்கள் மாற்றப்பட்டனர்.';

  @override
  String staffAssigned(String name, String site) {
    return '$name $site இல் நியமிக்கப்பட்டார்.';
  }

  @override
  String staffUnassigned(String name) {
    return '$name சைட்டிலிருந்து நீக்கப்பட்டார்.';
  }

  @override
  String locationCaptured(int meters) {
    return 'லொகேஷன் அமைக்கப்பட்டது (சுமார் $meters மீ. துல்லியம்).';
  }

  @override
  String get locationMocked =>
      'உங்கள் ஃபோன் போலி லொகேஷன் ஆப்பைப் பயன்படுத்துகிறது. அதை நிறுத்தி மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get locationClear => 'லொகேஷனை அழி';

  @override
  String get siteNoLocation => 'லொகேஷன் அமைக்கப்படவில்லை. ஸ்டாஃப் அப்டேட்களை சைட்டுடன் சரிபார்க்க முடியாது.';

  @override
  String get siteContactNone => 'சைட் தொடர்பு இல்லை';

  @override
  String personSupervisedBy(String name) {
    return '$name இன் கீழ்';
  }

  @override
  String get commonActions => 'மேலும் செயல்கள்';

  @override
  String get milestonesTitle => 'கட்டண அட்டவணை';

  @override
  String staffGreeting(String name) {
    return 'வணக்கம், $name';
  }

  @override
  String get staffYourEngineer => 'உங்கள் இன்ஜினியர்';

  @override
  String get staffNotAssigned =>
      'நீங்கள் இன்னும் சைட்டில் நியமிக்கப்படவில்லை. உங்கள் இன்ஜினியர் அல்லது அட்மினைத் தொடர்பு கொள்ளவும்.';

  @override
  String get attendanceTitle => 'வருகை';

  @override
  String get attendanceToday => 'இன்றைய வருகை';

  @override
  String get checkIn => 'செக் இன்';

  @override
  String get checkOut => 'செக் அவுட்';

  @override
  String get checkingLocation => 'உங்கள் இடத்தைக் கண்டறிகிறது…';

  @override
  String checkedInAt(String time) {
    return '$time க்கு செக் இன் செய்தீர்கள்';
  }

  @override
  String checkedOutAt(String time) {
    return '$time க்கு செக் அவுட் செய்தீர்கள்';
  }

  @override
  String workedDuration(int hours, int minutes) {
    return '$hours மணி $minutes நிமி வேலை';
  }

  @override
  String get notCheckedInYet => 'நீங்கள் இன்னும் செக் இன் செய்யவில்லை.';

  @override
  String get checkInDone => 'செக் இன் ஆனது. நல்ல நாளாக அமையட்டும்!';

  @override
  String get checkOutDone => 'செக் அவுட் ஆனது. நாளை சந்திப்போம்!';

  @override
  String get checkOutConfirmTitle => 'இப்போது செக் அவுட் செய்யவா?';

  @override
  String get checkOutConfirmBody => 'இன்று மீண்டும் செக் இன் செய்ய முடியாது.';

  @override
  String get checkInNotToday => 'இன்று செக் இன் தேவையில்லை.';

  @override
  String get locationFlagOutside => 'சைட்டிலிருந்து தொலைவில்';

  @override
  String get locationFlagMocked => 'போலி லொகேஷன்';

  @override
  String get locationFlagNoPermission => 'லொகேஷன் அனுமதி இல்லை';

  @override
  String get locationFlagUnavailable => 'லொகேஷன் இல்லை';

  @override
  String get locationFlagOk => 'சைட்டில்';

  @override
  String slotWindow(String start, String end) {
    return '$start – $end';
  }

  @override
  String get slotTakePhoto => 'புகைப்படம் எடு';

  @override
  String slotSentAt(String time) {
    return '$time க்கு அனுப்பப்பட்டது';
  }

  @override
  String get slotSentOffline => 'பின்னர் அனுப்பப்பட்டது (ஆஃப்லைன்)';

  @override
  String slotOpensAt(String time) {
    return '$time க்கு திறக்கும்';
  }

  @override
  String slotDueBy(String time) {
    return '$time க்குள் அனுப்பவும்';
  }

  @override
  String get slotCheckInFirst => 'இந்த அப்டேட்டை அனுப்ப முதலில் செக் இன் செய்யவும்.';

  @override
  String get slotSavedOnPhone => 'ஃபோனில் சேமிக்கப்பட்டது, அனுப்பக் காத்திருக்கிறது';

  @override
  String captureTitle(String slot) {
    return '$slot அப்டேட்';
  }

  @override
  String get captureRetake => 'மீண்டும் எடு';

  @override
  String get captureFromGallery => 'கேலரியிலிருந்து தேர்ந்தெடு';

  @override
  String get captureGalleryNote =>
      'கேலரி புகைப்படங்கள் சரிபார்ப்புக்குக் குறிக்கப்படும். முடிந்தவரை கேமராவைப் பயன்படுத்தவும்.';

  @override
  String get captureDescriptionLabel => 'என்ன வேலை செய்யப்பட்டது?';

  @override
  String get captureDescriptionHint => 'எ.கா. 2வது மாடி கிழக்குப் பக்கம் பூச்சு வேலை';

  @override
  String get captureDescriptionTooShort => 'வேலை பற்றி சில வார்த்தைகள் எழுதவும்.';

  @override
  String get capturePhotoRequired => 'முதலில் வேலையின் புகைப்படம் எடுக்கவும்.';

  @override
  String get captureSend => 'அப்டேட் அனுப்பு';

  @override
  String captureSending(int percent) {
    return 'அனுப்புகிறது… $percent%';
  }

  @override
  String captureSent(String slot) {
    return '$slot அப்டேட் அனுப்பப்பட்டது.';
  }

  @override
  String get captureQueued => 'இணைப்பு இல்லை. உங்கள் அப்டேட் சேமிக்கப்பட்டது, தானாக அனுப்பப்படும்.';

  @override
  String captureLocationFound(int meters) {
    return 'லொகேஷன் கிடைத்தது (சுமார் $meters மீ. துல்லியம்)';
  }

  @override
  String get captureLocationMarked => 'அப்டேட் லொகேஷன் இல்லாமல் அனுப்பப்பட்டு குறிக்கப்படும்.';

  @override
  String get captureCameraFailed => 'கேமராவைத் திறக்க முடியவில்லை. மீண்டும் முயற்சி செய்யவும்.';

  @override
  String get queueTitle => 'அனுப்பக் காத்திருக்கிறது';

  @override
  String get queueWaiting => 'இணைப்புக்காகக் காத்திருக்கிறது';

  @override
  String get queueSending => 'அனுப்புகிறது…';

  @override
  String queueFailed(String reason) {
    return 'அனுப்பப்படவில்லை: $reason';
  }

  @override
  String queueTaken(String slot, String time) {
    return '$slot · $time க்கு எடுக்கப்பட்டது';
  }

  @override
  String get queueDiscard => 'நீக்கு';

  @override
  String get queueDiscardTitle => 'இந்த அப்டேட்டை நீக்கவா?';

  @override
  String get queueDiscardBody => 'புகைப்படமும் விவரமும் இந்த ஃபோனிலிருந்து நீக்கப்படும்.';

  @override
  String get queueSendNow => 'இப்போது அனுப்பு';

  @override
  String get historyTitle => 'உங்கள் அப்டேட்கள்';

  @override
  String get historyEmpty => 'இன்னும் அப்டேட்கள் இல்லை.';

  @override
  String get attendanceHistoryTitle => 'முந்தைய நாட்கள்';

  @override
  String get attendanceHistoryEmpty => 'இன்னும் வருகை பதிவு இல்லை.';

  @override
  String get photoAwaitingReview => 'புகைப்படம் சரிபார்ப்புக்குக் காத்திருக்கிறது';

  @override
  String get photoReviewed => 'புகைப்படம் சரிபார்க்கப்பட்டது, நீக்கப்படுகிறது';

  @override
  String get photoRemovedReviewed => 'சரிபார்த்த பின் புகைப்படம் நீக்கப்பட்டது';

  @override
  String get photoRemovedExpired => 'சரிபார்ப்புக் காலம் முடிந்ததால் புகைப்படம் நீக்கப்பட்டது';

  @override
  String get photoFromGallery => 'கேலரியிலிருந்து';

  @override
  String get notificationsEmpty => 'அனைத்தையும் பார்த்துவிட்டீர்கள்.';

  @override
  String get notificationsMarkAllRead => 'அனைத்தையும் படித்ததாகக் குறி';

  @override
  String get timeJustNow => 'இப்போதுதான்';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes நிமி முன்';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours மணி முன்';
  }

  @override
  String timeYesterday(String time) {
    return 'நேற்று, $time';
  }

  @override
  String get notificationUnread => 'படிக்காதது';

  @override
  String get statYourSites => 'உங்கள் சைட்கள்';

  @override
  String get reviewTitle => 'சரிபார்க்க வேண்டிய புகைப்படங்கள்';

  @override
  String get reviewEmpty => 'அனைத்து புகைப்படங்களும் சரிபார்க்கப்பட்டன.';

  @override
  String get siteTabToday => 'இன்று';

  @override
  String get boardNoStaff => 'இந்த சைட்டில் ஸ்டாஃப் இல்லை.';

  @override
  String get boardNotCheckedIn => 'செக் இன் இல்லை';

  @override
  String boardCheckedIn(String time) {
    return 'வருகை $time';
  }

  @override
  String boardCheckedOut(String time) {
    return 'புறப்பாடு $time';
  }

  @override
  String get boardPreviousDay => 'முந்தைய நாள்';

  @override
  String get boardNextDay => 'அடுத்த நாள்';

  @override
  String get boardToReview => 'சரிபார்க்க';

  @override
  String photoViewerTitle(String name, String slot) {
    return '$name · $slot';
  }

  @override
  String get photoDeleted =>
      'இந்தப் புகைப்படம் நீக்கப்பட்டது. சரிபார்த்த பின் அல்லது ஒரு நாளுக்குப் பின் புகைப்படங்கள் நீக்கப்படும். அப்டேட் வைக்கப்படும்.';

  @override
  String get photoLoadFailed => 'புகைப்படத்தை ஏற்ற முடியவில்லை.';

  @override
  String updateTakenAt(String time) {
    return '$time க்கு எடுக்கப்பட்டது';
  }

  @override
  String updateSentAt(String time) {
    return '$time க்கு அனுப்பப்பட்டது';
  }

  @override
  String updateDistance(int meters) {
    return 'சைட்டிலிருந்து $meters மீ.';
  }

  @override
  String get reviewEngineerDone => 'இன்ஜினியர் சரிபார்த்தார்';

  @override
  String get reviewEngineerPending => 'இன்ஜினியர் சரிபார்க்கவில்லை';

  @override
  String get reviewAdminDone => 'அட்மின் சரிபார்த்தார்';

  @override
  String get reviewAdminPending => 'அட்மின் சரிபார்க்கவில்லை';

  @override
  String get engineerUpdatesTitle => 'அட்மினுக்கு அப்டேட்கள்';

  @override
  String get engineerUpdateNew => 'புதிய அப்டேட்';

  @override
  String get engineerUpdatesEmpty => 'இன்னும் அப்டேட்கள் இல்லை.';

  @override
  String get engineerUpdateSent => 'அப்டேட் அட்மினுக்கு அனுப்பப்பட்டது.';

  @override
  String engineerUpdateSeen(String time) {
    return 'அட்மின் பார்த்தார் $time';
  }

  @override
  String get engineerUpdateNotSeen => 'அட்மின் இன்னும் பார்க்கவில்லை';

  @override
  String get engineerUpdateTypeProgress => 'முன்னேற்றம்';

  @override
  String get engineerUpdateTypeCompletedWork => 'முடிந்த வேலை';

  @override
  String get engineerUpdateTypeMaterialsRequired => 'பொருட்கள் தேவை';

  @override
  String get engineerUpdateTypeSafetyConcern => 'பாதுகாப்புக் கவலை';

  @override
  String get engineerUpdateTypeClientRequirement => 'கிளையண்ட் தேவை';

  @override
  String get engineerUpdateTypeRemark => 'குறிப்பு';

  @override
  String get engineerUpdateTypeDailyReport => 'தினசரி அறிக்கை';

  @override
  String get fieldType => 'வகை';

  @override
  String get fieldPriority => 'முன்னுரிமை';

  @override
  String get fieldTitle => 'தலைப்பு';

  @override
  String get fieldTitleOptional => 'தலைப்பு (விருப்பம்)';

  @override
  String get fieldDescription => 'விவரம்';

  @override
  String get fieldPhotos => 'புகைப்படங்கள்';

  @override
  String fieldProgressValue(int percent) {
    return 'சைட் முன்னேற்றம்: $percent%';
  }

  @override
  String get photosAdd => 'புகைப்படம் சேர்';

  @override
  String photosLimit(int max) {
    return 'அதிகபட்சம் $max புகைப்படங்கள்';
  }

  @override
  String get photoCamera => 'கேமரா';

  @override
  String get photoGallery => 'கேலரி';

  @override
  String get commonRemove => 'நீக்கு';

  @override
  String get commonSend => 'அனுப்பு';

  @override
  String get issuesTitle => 'பிரச்சனைகள்';

  @override
  String get issueNew => 'பிரச்சனையைத் தெரிவி';

  @override
  String get issuesEmpty => 'இங்கே பிரச்சனைகள் இல்லை.';

  @override
  String get issueReportedDone => 'பிரச்சனை பதிவு செய்யப்பட்டது.';

  @override
  String issueReportedBy(String name, String time) {
    return '$name தெரிவித்தார் · $time';
  }

  @override
  String issueResolvedBy(String name, String time) {
    return '$name தீர்த்தார் · $time';
  }

  @override
  String get issueStartWork => 'வேலையைத் தொடங்கு';

  @override
  String get issueResolve => 'தீர்க்கப்பட்டதாகக் குறி';

  @override
  String get issueReopen => 'மீண்டும் திற';

  @override
  String get issueResolveTitle => 'பிரச்சனையைத் தீர்';

  @override
  String get issueResolutionLabel => 'என்ன செய்யப்பட்டது?';

  @override
  String get issueUpdatedDone => 'பிரச்சனை புதுப்பிக்கப்பட்டது.';

  @override
  String get issueFilterUnresolved => 'தீர்க்கப்படாதவை';

  @override
  String attachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count புகைப்படங்கள்',
      one: '1 புகைப்படம்',
    );
    return '$_temp0';
  }

  @override
  String get commonView => 'பார்';

  @override
  String get paymentsAll => 'அனைத்து வரவுகள்';

  @override
  String get paymentsRecord => 'வரவைப் பதிவு செய்';

  @override
  String get paymentRecorded => 'வரவு பதிவு செய்யப்பட்டது.';

  @override
  String get paymentVoid => 'வரவை ரத்து செய்';

  @override
  String get paymentVoidTitle => 'இந்த வரவை ரத்து செய்யவா?';

  @override
  String get paymentVoidBody => 'இது வரலாற்றில் ரத்து என்று இருக்கும், சைட்டின் மொத்தத்தில் சேர்க்கப்படாது.';

  @override
  String get paymentVoidReason => 'காரணம்';

  @override
  String get paymentVoided => 'வரவு ரத்து செய்யப்பட்டது.';

  @override
  String paymentVoidedBy(String name, String reason) {
    return '$name ரத்து செய்தார்: $reason';
  }

  @override
  String get paymentVoidChip => 'ரத்து';

  @override
  String paymentRecordedBy(String name) {
    return '$name பதிவு செய்தார்';
  }

  @override
  String get paymentMethodCash => 'ரொக்கம்';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodBankTransfer => 'வங்கிப் பரிமாற்றம்';

  @override
  String get paymentMethodCheque => 'காசோலை';

  @override
  String get paymentMethodOther => 'மற்றவை';

  @override
  String get fieldAmount => 'தொகை';

  @override
  String get fieldPaidOn => 'செலுத்திய தேதி';

  @override
  String get fieldMethod => 'முறை';

  @override
  String get fieldReference => 'குறிப்பு எண் (காசோலை அல்லது UTR)';

  @override
  String get fieldRemarks => 'குறிப்புகள்';

  @override
  String get fieldDueDate => 'கெடு தேதி';

  @override
  String get milestoneAdd => 'தவணை சேர்';

  @override
  String get milestoneEdit => 'தவணையைத் திருத்து';

  @override
  String get milestoneSaved => 'தவணை சேமிக்கப்பட்டது.';

  @override
  String get milestoneDelete => 'தவணையை நீக்கு';

  @override
  String get milestoneDeleteTitle => 'இந்தத் தவணையை நீக்கவா?';

  @override
  String get milestoneDeleteBody => 'வரவுகள் பதிவில் இருக்கும்; மீதமுள்ள தவணைகளில் கணக்கிடப்படும்.';

  @override
  String get milestoneDeleted => 'தவணை நீக்கப்பட்டது.';

  @override
  String get paymentsEmpty => 'இன்னும் வரவுகள் இல்லை.';

  @override
  String paymentsReceivedOf(String received, String contract) {
    return '$contract இல் $received பெறப்பட்டது';
  }

  @override
  String paymentsNextDue(String title, String amount, String date) {
    return 'அடுத்தது: $title · $amount $date க்குள்';
  }

  @override
  String get paymentsShowVoided => 'ரத்தானவற்றையும் காட்டு';

  @override
  String get paymentsReceivedTitle => 'பெறப்பட்ட வரவுகள்';

  @override
  String get paymentsBySite => 'சைட் வாரியாக';

  @override
  String get paymentsNoSites => 'இன்னும் சைட்கள் இல்லை.';

  @override
  String get reportsTitle => 'அறிக்கைகள்';

  @override
  String get reportsEntrySubtitle => 'வருகை, புகைப்பட அப்டேட்கள் மற்றும் பல, எந்தத் தேதிக்கும்';

  @override
  String get reportsExport => 'CSV ஏற்றுமதி';

  @override
  String reportsTooLong(int days) {
    return 'அதிகபட்சம் $days நாட்கள் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String reportsRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get reportsAllSites => 'அனைத்து சைட்கள்';

  @override
  String get reportKindSites => 'சைட்கள்';

  @override
  String get reportKindStaff => 'ஸ்டாஃப்';

  @override
  String get reportKindEngineers => 'இன்ஜினியர்கள்';

  @override
  String get reportKindPayments => 'பணம் வரவு';

  @override
  String get reportKindStock => 'ஸ்டாக்';

  @override
  String get reportPeriodThisWeek => 'இந்த வாரம்';

  @override
  String get reportPeriodThisMonth => 'இந்த மாதம்';

  @override
  String get reportPeriodLastMonth => 'கடந்த மாதம்';

  @override
  String get reportPeriodCustom => 'தேதிகளைத் தேர்ந்தெடு';

  @override
  String get reportsEmpty => 'இந்தத் தேதிகளில் எதுவும் இல்லை.';

  @override
  String get reportsGroupUpdates => 'புகைப்பட அப்டேட்கள்';

  @override
  String get reportsGroupAttendance => 'வருகை';

  @override
  String get reportsGroupWork => 'அப்டேட்கள் மற்றும் பிரச்சனைகள்';

  @override
  String get reportsGroupReviews => 'புகைப்படச் சரிபார்ப்பு';

  @override
  String get reportsUpdatesSent => 'அனுப்பப்பட்டவை';

  @override
  String get reportsUpdatesMissed => 'விடுபட்டவை';

  @override
  String get reportsSentOffline => 'ஆஃப்லைனில் அனுப்பியவை';

  @override
  String get reportsLocationFlagged => 'லொகேஷன் குறிக்கப்பட்டவை';

  @override
  String get reportsEngineerUpdates => 'அட்மினுக்கு அப்டேட்கள்';

  @override
  String get reportsIssuesOpened => 'திறக்கப்பட்ட பிரச்சனைகள்';

  @override
  String get reportsIssuesResolved => 'தீர்க்கப்பட்ட பிரச்சனைகள்';

  @override
  String get reportsIssuesOpenNow => 'இப்போது திறந்தவை';

  @override
  String get reportsIssuesReported => 'தெரிவிக்கப்பட்ட பிரச்சனைகள்';

  @override
  String get reportsPhotos => 'புகைப்படங்கள்';

  @override
  String get reportsReviewed => 'சரிபார்க்கப்பட்டவை';

  @override
  String get reportsReviewRate => 'சரிபார்ப்பு விகிதம்';

  @override
  String get reportsReviewMinutes => 'சரிபார்க்க ஆன நிமிடங்கள்';

  @override
  String reportsCompliance(int percent) {
    return '$percent% அனுப்பப்பட்டது';
  }

  @override
  String get reportsNothingDue => 'நிலுவை இல்லை';

  @override
  String get reportsReceivedInRange => 'இந்தத் தேதிகளில் பெறப்பட்டது';

  @override
  String reportsPaymentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count வரவுகள்', one: '1 வரவு');
    return '$_temp0';
  }

  @override
  String get reportsInRange => 'இந்தத் தேதிகளில்';

  @override
  String get reportsReceivedToDate => 'இதுவரை பெறப்பட்டது';

  @override
  String get reportsPaymentsInRange => 'இந்தத் தேதிகளின் வரவுகள்';

  @override
  String get reportsNoPayments => 'இந்தத் தேதிகளில் வரவுகள் இல்லை.';

  @override
  String get locationApproximate =>
      'தோராயமான லொகேஷன் மட்டுமே அனுமதிக்கப்பட்டுள்ளது, எனவே சைட்டிலிருந்து தொலைவில் எனக் குறிக்கப்படலாம். இந்த ஆப்புக்கு \"துல்லியமான லொகேஷன்\" ஐ ஆன் செய்யவும்.';

  @override
  String get notFoundTitle => 'இந்தப் பக்கம் கிடைக்கவில்லை';

  @override
  String get notFoundMessage => 'இணைப்பு பழையதாகவோ தவறாகவோ இருக்கலாம்.';

  @override
  String get notFoundGoHome => 'முகப்புக்குச் செல்';

  @override
  String get fieldDate => 'தேதி';

  @override
  String get fieldNoteOptional => 'குறிப்பு (விருப்பம்)';

  @override
  String get stockTitle => 'ஸ்டாக்';

  @override
  String get stockEntrySubtitle => 'கிடங்குகள், பொருட்கள் மற்றும் டெலிவரிகள்';

  @override
  String get stockEngineerSubtitle => 'கிடங்குகளில் என்ன உள்ளது';

  @override
  String get stockDeliveriesToConfirm => 'உறுதிப்படுத்த வேண்டிய டெலிவரிகள்';

  @override
  String stockLowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஸ்டாக் குறைவு',
      one: '1 ஸ்டாக் குறைவு',
    );
    return '$_temp0';
  }

  @override
  String stockToConfirmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உறுதிப்படுத்த வேண்டும்',
      one: '1 உறுதிப்படுத்த வேண்டும்',
    );
    return '$_temp0';
  }

  @override
  String get stockGodowns => 'கிடங்குகள்';

  @override
  String get stockGodownLabel => 'கிடங்கு';

  @override
  String get stockSiteLabel => 'சைட்';

  @override
  String get stockNoGodowns => 'இன்னும் கிடங்குகள் இல்லை.';

  @override
  String get stockNoGodownsAdmin => 'இன்னும் கிடங்குகள் இல்லை. மேலே உள்ள மெனுவிலிருந்து சேர்க்கவும்.';

  @override
  String stockArrivingCount(int count) {
    return '$count வழியில்';
  }

  @override
  String get stockPlaceSupplier => 'சப்ளையர்';

  @override
  String get stockPlaceUsed => 'பயன்படுத்தப்பட்டது';

  @override
  String get stockPlaceWaste => 'வீணானது';

  @override
  String get stockPlaceCount => 'எண்ணிக்கை திருத்தம்';

  @override
  String get stockKindPurchase => 'வாங்கியது';

  @override
  String get stockKindTransfer => 'அனுப்பியது';

  @override
  String get stockKindUsage => 'பயன்படுத்தியது';

  @override
  String get stockKindWriteOff => 'வீணானது';

  @override
  String get stockKindAdjustment => 'எண்ணிக்கை திருத்தம்';

  @override
  String get stockStatusOnTheWay => 'வழியில்';

  @override
  String get stockStatusCancelled => 'ரத்து';

  @override
  String get stockStatusShort => 'குறைவு';

  @override
  String stockShortChip(String quantity) {
    return '$quantity குறைவு';
  }

  @override
  String get stockLow => 'குறைவு';

  @override
  String stockAndMore(String first, int count) {
    return '$first மற்றும் $count மேலும்';
  }

  @override
  String get stockCountNoDifference => 'எண்ணிக்கை: வேறுபாடு இல்லை';

  @override
  String get stockEntryTitle => 'ஸ்டாக் பதிவு';

  @override
  String get stockConfirm => 'உறுதிப்படுத்து';

  @override
  String get stockConfirmReceived => 'பெற்றதை உறுதிப்படுத்து';

  @override
  String stockReceiveIntro(String from, String date) {
    return '$date அன்று $from இலிருந்து அனுப்பப்பட்டது. உண்மையில் வந்ததை உள்ளிடவும்.';
  }

  @override
  String get stockWhatArrived => 'என்ன வந்தது';

  @override
  String stockSentQuantity(String quantity) {
    return 'அனுப்பியது: $quantity';
  }

  @override
  String stockReceiveTooMuch(String quantity) {
    return '$quantity மட்டுமே அனுப்பப்பட்டது.';
  }

  @override
  String get stockShortNote => 'மீதி என்ன ஆனது?';

  @override
  String get stockReceivePhotos => 'வந்தவற்றின் புகைப்படங்கள்';

  @override
  String get stockPhotoRequired => 'வந்தவற்றின் குறைந்தது ஒரு புகைப்படம் சேர்க்கவும்.';

  @override
  String get stockReceived => 'ஸ்டாக் பெறப்பட்டது.';

  @override
  String get stockReceivedTitle => 'பெறப்பட்டது';

  @override
  String stockReceivedOf(String received, String sent) {
    return '$sent இல் $received வந்தது';
  }

  @override
  String stockReceivedBy(String name) {
    return '$name உறுதிப்படுத்தினார்';
  }

  @override
  String stockRecordedBy(String name) {
    return '$name பதிவு செய்தார்';
  }

  @override
  String stockDcNumberIs(String number) {
    return 'DC $number';
  }

  @override
  String stockBillNoIs(String number) {
    return 'பில் $number';
  }

  @override
  String stockAtRate(String price, String unit) {
    return 'ஒரு $unit க்கு $price';
  }

  @override
  String get stockTotalAmount => 'மொத்தம்';

  @override
  String get stockDcPhotos => 'டெலிவரி சலான் புகைப்படம்';

  @override
  String get stockBillPhotos => 'பில் புகைப்படங்கள்';

  @override
  String get stockBillPhotosOptional => 'பில் புகைப்படங்கள் (விருப்பம்)';

  @override
  String get stockPhotosOptional => 'புகைப்படங்கள் (விருப்பம்)';

  @override
  String get stockDcPhotoRequired => 'டெலிவரி சலான் புகைப்படம் சேர்க்கவும்.';

  @override
  String get stockCancel => 'பதிவை ரத்து செய்';

  @override
  String get stockCancelTitle => 'இந்தப் பதிவை ரத்து செய்யவா?';

  @override
  String get stockCancelBody => 'ஸ்டாக் வந்த இடத்திற்கே திரும்பும். பதிவு வரலாற்றில் ரத்து என்று இருக்கும்.';

  @override
  String get stockCancelReason => 'ஏன்?';

  @override
  String get stockCancelled => 'பதிவு ரத்து செய்யப்பட்டது.';

  @override
  String stockCancelledBy(String name, String reason) {
    return '$name ரத்து செய்தார்: $reason';
  }

  @override
  String get stockActionPurchase => 'ஸ்டாக் உள்வரவு';

  @override
  String get stockActionSend => 'ஸ்டாக் அனுப்பு';

  @override
  String get stockActionSendOn => 'கிடங்குக்குத் திருப்பு';

  @override
  String get stockActionUse => 'பயன்பாட்டைப் பதிவு செய்';

  @override
  String get stockActionWriteOff => 'வீணானதாகப் பதிவு செய்';

  @override
  String get stockActionCount => 'ஸ்டாக் எண்ணிக்கை';

  @override
  String get stockIntoGodown => 'கிடங்குக்குள்';

  @override
  String get stockSendFrom => 'எங்கிருந்து அனுப்ப';

  @override
  String get stockSendTo => 'எங்கே அனுப்ப';

  @override
  String get stockAt => 'எங்கே';

  @override
  String get stockChooseSource => 'முதலில் ஸ்டாக் எங்கிருந்து வருகிறது என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get stockCountedOn => 'எண்ணிய தேதி';

  @override
  String get stockSupplier => 'சப்ளையர் (விருப்பம்)';

  @override
  String get stockBillNo => 'பில் அல்லது இன்வாய்ஸ் எண் (விருப்பம்)';

  @override
  String get stockDcNumber => 'DC எண்';

  @override
  String get stockMaterials => 'பொருட்கள்';

  @override
  String get stockMaterial => 'பொருள்';

  @override
  String get stockQuantity => 'அளவு';

  @override
  String get stockCountedQuantity => 'எண்ணிய அளவு';

  @override
  String get stockRate => 'ஒரு யூனிட் விலை (₹)';

  @override
  String stockRatePer(String unit) {
    return 'ஒரு $unit விலை (₹)';
  }

  @override
  String stockAvailable(String quantity) {
    return 'கிடைப்பது: $quantity';
  }

  @override
  String stockOnBooks(String quantity) {
    return 'பதிவில்: $quantity';
  }

  @override
  String stockOnlyAvailable(String quantity) {
    return '$quantity மட்டுமே கிடைக்கிறது.';
  }

  @override
  String get stockAddMaterial => 'பொருள் சேர்';

  @override
  String get stockRemoveLine => 'நீக்கு';

  @override
  String get stockNothingToChoose => 'இங்கே தேர்ந்தெடுக்க ஸ்டாக் இல்லை.';

  @override
  String get stockUsedFor => 'எதற்குப் பயன்பட்டது, எ.கா. முதல் மாடி ஸ்லாப் (விருப்பம்)';

  @override
  String get stockWhatHappened => 'அதற்கு என்ன ஆனது';

  @override
  String get stockCountNote => 'எண்ணிக்கை ஏன் வேறுபடுகிறது';

  @override
  String get stockSaved => 'ஸ்டாக் சேமிக்கப்பட்டது.';

  @override
  String get stockCountMatched => 'எண்ணிக்கை பதிவுடன் பொருந்துகிறது. திருத்த எதுவும் இல்லை.';

  @override
  String get stockSendHere => 'இங்கே ஸ்டாக் அனுப்பு';

  @override
  String get stockSendEverything => 'அனைத்தையும் கிடங்குக்குத் திருப்பு';

  @override
  String get stockArrivingHere => 'இங்கே வருகிறது';

  @override
  String get stockLeavingHere => 'அனுப்பப்பட்டது, உறுதி இல்லை';

  @override
  String get stockOnSite => 'சைட்டில்';

  @override
  String get stockInGodown => 'இந்தக் கிடங்கில்';

  @override
  String get stockUsedUp => 'பயன்படுத்தப்பட்டது அல்லது அனுப்பப்பட்டது';

  @override
  String get stockNothingHere => 'இப்போது இங்கே எதுவும் இல்லை.';

  @override
  String get stockSiteEmpty => 'இந்த சைட்டில் இன்னும் ஸ்டாக் இல்லை';

  @override
  String get stockSiteEmptyBody => 'கிடங்கிலிருந்து அனுப்பிய ஸ்டாக் சைட் உறுதிப்படுத்தியதும் இங்கே தெரியும்.';

  @override
  String get godownEmpty => 'இந்தக் கிடங்கில் இன்னும் எதுவும் இல்லை';

  @override
  String stockReceivedTotal(String quantity) {
    return 'பெறப்பட்டது $quantity';
  }

  @override
  String stockUsedTotal(String quantity) {
    return 'பயன்பாடு $quantity';
  }

  @override
  String stockSentOutTotal(String quantity) {
    return 'அனுப்பியது $quantity';
  }

  @override
  String stockWastedTotal(String quantity) {
    return 'வீணானது $quantity';
  }

  @override
  String stockWorth(String amount) {
    return 'மதிப்பு $amount';
  }

  @override
  String get stockValueUsed => 'பயன்படுத்திய பொருள்';

  @override
  String get stockValueOnSite => 'இப்போது சைட்டில்';

  @override
  String get stockValueOnHand => 'ஸ்டாக் மதிப்பு';

  @override
  String get stockHistory => 'வரலாறு';

  @override
  String get stockToConfirm => 'உறுதிப்படுத்த வேண்டியவை';

  @override
  String get stockNothingToConfirm => 'நீங்கள் உறுதிப்படுத்த எதுவும் இல்லை.';

  @override
  String get stockNoEntries => 'இன்னும் ஸ்டாக் பதிவுகள் இல்லை.';

  @override
  String get stockSearch => 'பொருட்களைத் தேடு';

  @override
  String get stockNoMaterials => 'இன்னும் பொருட்கள் இல்லை';

  @override
  String get stockNoMaterialsBody =>
      'நீங்கள் ஸ்டாக்கில் வைக்கும் பொருட்களைச் சேர்க்கவும். எப்போது வேண்டுமானாலும் மேலும் சேர்க்கலாம்.';

  @override
  String get stockNoMatch => 'பொருந்தும் பொருட்கள் இல்லை.';

  @override
  String stockOnSitesTotal(String quantity) {
    return 'சைட்களில் $quantity';
  }

  @override
  String get stockInGodowns => 'கிடங்குகளில்';

  @override
  String stockMinimum(String quantity) {
    return 'குறைந்தபட்சம் $quantity';
  }

  @override
  String stockInTransitTotal(String quantity) {
    return '$quantity வழியில்';
  }

  @override
  String stockAveragePrice(String price, String unit) {
    return 'சராசரி ஒரு $unit க்கு $price';
  }

  @override
  String get stockNoneInGodowns => 'இப்போது கிடங்குகளில் இல்லை.';

  @override
  String get stockAtSites => 'சைட்களில்';

  @override
  String get stockNotAtSites => 'இப்போது சைட்களில் இல்லை.';

  @override
  String get stockLatest => 'சமீபத்தியது';

  @override
  String get stockStaffUsageTitle => 'இன்றைய பொருள் பயன்பாடு';

  @override
  String get stockUsageRecorded => 'பதிவு செய்யப்பட்டது';

  @override
  String get stockUsageNotRecorded => 'இன்னும் பதிவு இல்லை';

  @override
  String get stockRecord => 'பதிவு செய்';

  @override
  String get stockLeftTitle => 'இந்த சைட்டில் இன்னும் ஸ்டாக் உள்ளது';

  @override
  String stockLeftMore(int count) {
    return 'மேலும் $count';
  }

  @override
  String get stockLeftOnTheWay => 'சில ஸ்டாக் இந்த சைட்டுக்கு வருகிறது அல்லது போகிறது.';

  @override
  String get stockLeftBody =>
      'முதலில் சைட்டின் ஸ்டாக் டேபிலிருந்து கிடங்குக்குத் திருப்பவும், அல்லது இப்போது சைட்டை முடித்து பின்னர் பார்க்கவும்.';

  @override
  String get stockLeftComplete => 'இருந்தாலும் முடி';

  @override
  String get godownNew => 'புதிய கிடங்கு';

  @override
  String get godownEdit => 'கிடங்கைத் திருத்து';

  @override
  String get godownSaved => 'கிடங்கு சேமிக்கப்பட்டது.';

  @override
  String get godownName => 'பெயர்';

  @override
  String get godownNameHint => 'எ.கா. முதன்மைக் கிடங்கு';

  @override
  String get godownAddress => 'முகவரி (விருப்பம்)';

  @override
  String get godownActive => 'திறந்துள்ளது';

  @override
  String get godownActiveHelper =>
      'மூடிய கிடங்கில் புதிய ஸ்டாக் வராது. வரலாறு இருக்கும். மூடும் முன் ஸ்டாக்கை வெளியே எடுக்கவும்.';

  @override
  String get godownClosed => 'மூடப்பட்டது';

  @override
  String get materialNew => 'புதிய பொருள்';

  @override
  String get materialEdit => 'பொருளைத் திருத்து';

  @override
  String get materialSaved => 'பொருள் சேமிக்கப்பட்டது.';

  @override
  String get materialName => 'பெயர்';

  @override
  String get materialNameHint => 'எ.கா. சிமெண்ட் OPC 53';

  @override
  String get materialUnit => 'யூனிட்';

  @override
  String get materialUnitHelper => 'எப்படி எண்ணப்படுகிறது. ஸ்டாக் பதிவான பிறகு மாற்ற முடியாது.';

  @override
  String get materialCategory => 'வகை (விருப்பம்)';

  @override
  String get materialCategoryHint => 'எ.கா. சிமெண்ட், ஸ்டீல்';

  @override
  String get materialMinimum => 'கிடங்குகளில் குறைந்தபட்சம் (விருப்பம்)';

  @override
  String get materialMinimumHelper => 'எல்லாக் கிடங்குகளும் சேர்த்து இதைவிடக் குறைந்தால் அட்மினுக்கு அறிவிப்பு வரும்.';

  @override
  String get materialActive => 'பயன்பாட்டில்';

  @override
  String get materialActiveHelper => 'நிறுத்தினால் வாங்கவோ கிடங்கிலிருந்து அனுப்பவோ முடியாது. வரலாறு இருக்கும்.';

  @override
  String get materialInactive => 'பயன்பாட்டில் இல்லை';

  @override
  String get reportsStockOpening => 'தொடக்க இருப்பு';

  @override
  String get reportsStockReceived => 'பெறப்பட்டது';

  @override
  String get reportsStockUsed => 'பயன்படுத்தியது';

  @override
  String get reportsStockClosing => 'இறுதி இருப்பு';

  @override
  String get reportsStockSentOut => 'வெளியே அனுப்பியது';

  @override
  String get reportsStockWasted => 'வீணானது';

  @override
  String get reportsStockAdjusted => 'எண்ணிக்கை திருத்தங்கள்';

  @override
  String get reportsStockUsedValue => 'பயன்பாட்டு மதிப்பு';

  @override
  String get roleGodownManager => 'கிடங்கு மேலாளர்';

  @override
  String get navRequests => 'கோரிக்கைகள்';

  @override
  String get navStock => 'ஸ்டாக்';

  @override
  String get signUpLink => 'COLLET VENTURES அமை (முதல் அட்மின்)';

  @override
  String get signUpTitle => 'COLLET VENTURES அமை';

  @override
  String get signUpIntro =>
      'முதல் அட்மின் கணக்கை உருவாக்கவும். அதன் பிறகு அட்மின்கள் மற்ற அனைவரையும் (இன்ஜினியர்கள், ஸ்டாஃப், கிடங்கு மேலாளர்கள், மற்ற அட்மின்கள்) நபர்கள் பகுதியிலிருந்து சேர்ப்பார்கள்.';

  @override
  String get signUpSubmit => 'அட்மின் கணக்கை உருவாக்கு';

  @override
  String get godownManagersTitle => 'கிடங்கு மேலாளர்கள்';

  @override
  String get godownManagersEmpty => 'இன்னும் கிடங்கு மேலாளர்கள் இல்லை.';

  @override
  String get godownManagerNew => 'புதிய கிடங்கு மேலாளர்';

  @override
  String get godownManagerEdit => 'கிடங்கு மேலாளரைத் திருத்து';

  @override
  String get adminsTitle => 'அட்மின்கள்';

  @override
  String get adminsEmpty => 'அட்மின்கள் எதுவும் இல்லை.';

  @override
  String get adminNew => 'புதிய அட்மின்';

  @override
  String get adminEdit => 'அட்மினைத் திருத்து';

  @override
  String get personGodowns => 'கிடங்குகள்';

  @override
  String get personGodownsHelper =>
      'இந்தக் கிடங்குகளில் அவர்கள் ஸ்டாக் வாங்குவார்கள், அனுமதிக்கப்பட்ட கோரிக்கைகளுக்கு சைட்களுக்கு அனுப்புவார்கள், திரும்பியவற்றை உறுதிப்படுத்துவார்கள்.';

  @override
  String get personNoGodowns => 'இன்னும் கிடங்கு இல்லை';

  @override
  String godownManagedBy(String names) {
    return '$names நிர்வகிக்கிறார்';
  }

  @override
  String get godownNoManager => 'இன்னும் மேலாளர் இல்லை: இங்கே வருவதை அட்மின்கள் உறுதிப்படுத்துவார்கள்.';

  @override
  String get godownsYours => 'உங்கள் கிடங்குகள்';

  @override
  String get stockReturnTo => 'எங்கே திருப்ப';

  @override
  String get stockSendSitesHint =>
      'அனுமதிக்கப்பட்ட பொருள் கோரிக்கைக்கு மட்டுமே சைட்களுக்கு ஸ்டாக் கிடைக்கும்: அனுப்ப கோரிக்கையைத் திறக்கவும்.';

  @override
  String get stockNoGodownsManager => 'உங்களுக்கு இன்னும் கிடங்கு ஒதுக்கப்படவில்லை. அட்மினிடம் கேளுங்கள்.';

  @override
  String get stockReturnsToConfirm => 'திரும்பியவற்றை உறுதிப்படுத்த';

  @override
  String get stockLowTitle => 'குறைந்த ஸ்டாக்';

  @override
  String get stockLowSubtitle => 'எல்லாக் கிடங்குகளும் சேர்த்து, குறைந்தபட்சத்துக்குக் கீழே';

  @override
  String stockForRequest(String code) {
    return '$code க்காக';
  }

  @override
  String get requestsTitle => 'பொருள் கோரிக்கைகள்';

  @override
  String get requestTitle => 'பொருள் கோரிக்கை';

  @override
  String get requestsAdminSubtitle => 'சைட்கள் கேட்பதை அனுமதி';

  @override
  String get requestsEngineerSubtitle => 'உங்கள் சைட்களுக்குப் பொருட்கள் கேளுங்கள்';

  @override
  String requestsToApproveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count அனுமதிக்குக் காத்திருக்கின்றன',
      one: '1 அனுமதிக்குக் காத்திருக்கிறது',
    );
    return '$_temp0';
  }

  @override
  String get requestsToSend => 'அனுப்ப வேண்டிய கோரிக்கைகள்';

  @override
  String get requestsEmpty => 'இங்கே பொருள் கோரிக்கைகள் இல்லை.';

  @override
  String get requestsEmptyManager =>
      'அனுப்ப எதுவும் இல்லை. உங்கள் கிடங்குகளுக்கான அனுமதிக்கப்பட்ட கோரிக்கைகள் இங்கே தெரியும்.';

  @override
  String get requestsOpenTitle => 'பொருள் கோரிக்கைகள்';

  @override
  String get requestsAll => 'அனைத்து கோரிக்கைகள்';

  @override
  String get requestsNoneOpen => 'திறந்த கோரிக்கைகள் இல்லை.';

  @override
  String get requestFilterOpen => 'திறந்தவை';

  @override
  String get requestFilterApproved => 'அனுமதிக்கப்பட்டவை';

  @override
  String get requestStagePending => 'அனுமதிக்குக் காத்திருக்கிறது';

  @override
  String get requestStageToSend => 'அனுமதிக்கப்பட்டது · அனுப்ப வேண்டும்';

  @override
  String get requestStagePartSent => 'பகுதி அனுப்பப்பட்டது';

  @override
  String get requestStageOnTheWay => 'வழியில்';

  @override
  String get requestStageAtSite => 'சைட்டில்';

  @override
  String get requestStageRejected => 'நிராகரிக்கப்பட்டது';

  @override
  String get requestStageWithdrawn => 'திரும்பப் பெறப்பட்டது';

  @override
  String get requestStageClosed => 'மூடப்பட்டது';

  @override
  String requestAskedBy(String name, String date) {
    return '$name கேட்டார் · $date';
  }

  @override
  String requestFromGodown(String godown) {
    return '$godown இலிருந்து';
  }

  @override
  String requestNeededBy(String date) {
    return '$date க்குள் தேவை';
  }

  @override
  String get requestSiteStock => 'சைட்டின் ஸ்டாக்';

  @override
  String get requestMaterial => 'பொருள் கேள்';

  @override
  String get requestNew => 'புதிய கோரிக்கை';

  @override
  String get requestNeededByOptional => 'எப்போது தேவை (விருப்பம்)';

  @override
  String get requestQuantityNeeded => 'தேவையான அளவு';

  @override
  String get requestWhatFor => 'எதற்கு? (விருப்பம்)';

  @override
  String get requestSubmit => 'கோரிக்கையை அனுப்பு';

  @override
  String requestSent(String code) {
    return '$code அனுமதிக்கு அனுப்பப்பட்டது.';
  }

  @override
  String get requestApprove => 'அனுமதி';

  @override
  String requestApproveTitle(String code) {
    return '$code ஐ அனுமதி';
  }

  @override
  String requestApproveIntro(String site, String name) {
    return '$site இதைக் கேட்டது ($name). அனுப்பும் கிடங்கையும் ஒவ்வொரு பொருளின் அளவையும் தேர்ந்தெடுக்கவும்.';
  }

  @override
  String get requestSupplyFrom => 'எந்தக் கிடங்கிலிருந்து அனுப்ப';

  @override
  String get requestApprovedQuantities => 'அனுமதித்த அளவுகள்';

  @override
  String get requestApproveZeroHint => 'அனுப்பாத பொருளுக்கு 0 உள்ளிடவும்.';

  @override
  String get requestApprovedQuantity => 'அனுமதித்த அளவு';

  @override
  String requestInGodown(String quantity) {
    return 'கிடங்கில்: $quantity';
  }

  @override
  String get requestNoteForSite => 'சைட்டுக்கான குறிப்பு (விருப்பம்)';

  @override
  String get requestApproveSomething => 'குறைந்தது ஒரு பொருளை அனுமதிக்கவும், அல்லது கோரிக்கையை நிராகரிக்கவும்.';

  @override
  String requestApproved(String code) {
    return '$code அனுமதிக்கப்பட்டது. கிடங்கு அனுப்பும்.';
  }

  @override
  String get requestReject => 'நிராகரி';

  @override
  String get requestRejectTitle => 'இந்தக் கோரிக்கையை நிராகரிக்கவா?';

  @override
  String get requestRejectReason => 'ஏன்? சைட் இதைப் பார்க்கும்.';

  @override
  String requestRejected(String code) {
    return '$code நிராகரிக்கப்பட்டது.';
  }

  @override
  String requestRejectedBecause(String name, String reason) {
    return '$name நிராகரித்தார்: $reason';
  }

  @override
  String requestApprovedFrom(String name, String godown) {
    return '$name அனுமதித்தார் · $godown இலிருந்து அனுப்பப்பட்டது';
  }

  @override
  String get requestWithdraw => 'கோரிக்கையைத் திரும்பப் பெறு';

  @override
  String requestWithdrawTitle(String code) {
    return '$code ஐத் திரும்பப் பெறவா?';
  }

  @override
  String get requestWithdrawBody => 'இது இன்னும் அனுமதிக்கப்படவில்லை. திரும்பப் பெற்றால் எதுவும் அனுப்பப்படாது.';

  @override
  String requestWithdrawn(String code) {
    return '$code திரும்பப் பெறப்பட்டது.';
  }

  @override
  String get requestSendNow => 'பொருள் அனுப்பு';

  @override
  String requestSendTitle(String code) {
    return '$code அனுப்பு';
  }

  @override
  String get requestDeliveries => 'டெலிவரிகள் மற்றும் திருப்பங்கள்';

  @override
  String requestAsked(String quantity) {
    return 'கேட்டது $quantity';
  }

  @override
  String get requestNotSupplied => 'அனுப்பப்படவில்லை';

  @override
  String requestSentAmount(String quantity) {
    return 'அனுப்பியது $quantity';
  }

  @override
  String requestOnTheWayAmount(String quantity) {
    return '$quantity வழியில்';
  }

  @override
  String requestArrivedAmount(String quantity) {
    return 'வந்தது $quantity';
  }

  @override
  String requestLeftAmount(String quantity) {
    return '$quantity அனுப்ப மீதம்';
  }

  @override
  String get requestConfirmFirst => 'இந்தக் கோரிக்கையை மூடும் முன் வழியில் உள்ள டெலிவரியை உறுதிப்படுத்தவும்.';

  @override
  String get requestClose => 'கோரிக்கையை மூடு';

  @override
  String requestCloseTitle(String code) {
    return '$code ஐ மூடு';
  }

  @override
  String get requestCloseIntro =>
      'வேலை முடிந்ததா? அனைத்தும் பயன்பட்டதா என்று சொல்லுங்கள், அல்லது மீதியைக் கிடங்குக்குத் திருப்புங்கள்.';

  @override
  String get requestOutcomeAllUsed => 'அனைத்தும் பயன்பட்டது';

  @override
  String requestOutcomeReturn(String godown) {
    return 'மீதியை $godown க்குத் திருப்பு';
  }

  @override
  String get requestGoingBack => 'திரும்பிச் செல்கிறது';

  @override
  String get requestNothingToReturn => 'இந்தக் கோரிக்கையிலிருந்து சைட்டில் எதுவும் மீதம் இல்லை.';

  @override
  String get requestReturnZeroHint => 'சைட்டில் இருப்பவற்றுக்கு 0 உள்ளிடவும்.';

  @override
  String get requestReturnSomething =>
      'திரும்பச் செல்வதை உள்ளிடவும், அல்லது \"அனைத்தும் பயன்பட்டது\" என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String requestClosed(String code) {
    return '$code மூடப்பட்டது.';
  }

  @override
  String requestClosedAllUsed(String name) {
    return '$name மூடினார்: அனைத்தும் பயன்பட்டது.';
  }

  @override
  String requestClosedLeftover(String name) {
    return '$name மூடினார்: மீதி கிடங்குக்குத் திருப்பப்பட்டது.';
  }

  @override
  String get attendanceOnLeave => 'விடுப்பில்';

  @override
  String get requestsMyTitle => 'என் கோரிக்கைகள்';

  @override
  String get requestsSeeAll => 'அனைத்தையும் பார்';

  @override
  String get requestsTabLeave => 'விடுப்பு';

  @override
  String get requestsTabMoneyFood => 'பணம் & சாப்பாடு';

  @override
  String get requestsTabMaterial => 'பொருள்';

  @override
  String get requestsNew => 'புதிய கோரிக்கை';

  @override
  String get requestsChooseKind => 'உங்களுக்கு என்ன தேவை?';

  @override
  String get requestKindLeave => 'விடுப்பு';

  @override
  String get requestKindLeaveHint => 'வேலையிலிருந்து விடுமுறை நாட்கள்';

  @override
  String get requestKindMoney => 'பணம்';

  @override
  String get requestKindMoneyHint => 'சம்பளத்தில் முன்பணம்';

  @override
  String get requestKindFood => 'சாப்பாடு';

  @override
  String get requestKindFoodHint => 'உங்களுக்கான சாப்பாடு';

  @override
  String get requestKindMaterial => 'பொருள்';

  @override
  String get requestKindMaterialHint => 'உங்கள் சைட்டுக்கான பொருட்கள்';

  @override
  String get requestSendForApproval => 'அனுமதிக்கு அனுப்பு';

  @override
  String requestSentForApproval(String code) {
    return '$code அனுமதிக்கு அனுப்பப்பட்டது.';
  }

  @override
  String get requestAskedByLabel => 'கேட்டவர்';

  @override
  String get requestAskedOn => 'கேட்ட தேதி';

  @override
  String get approvalPending => 'காத்திருக்கிறது';

  @override
  String get approvalApproved => 'அனுமதிக்கப்பட்டது';

  @override
  String get approvalRejected => 'நிராகரிக்கப்பட்டது';

  @override
  String get approvalCancelled => 'திரும்பப் பெறப்பட்டது';

  @override
  String approvalApprovedBy(String name) {
    return '$name அனுமதித்தார்';
  }

  @override
  String approvalApprovedDone(String code) {
    return '$code அனுமதிக்கப்பட்டது.';
  }

  @override
  String get approvalWithdrawnNote => 'கேட்டவர் திரும்பப் பெற்றார்.';

  @override
  String approvalApproveTitle(String code) {
    return '$code ஐ அனுமதிக்கவா?';
  }

  @override
  String approvalRejectTitle(String code) {
    return '$code ஐ நிராகரிக்கவா?';
  }

  @override
  String get approvalRejectReason => 'ஏன்? கேட்டவர் இதைப் பார்ப்பார்.';

  @override
  String get approvalWithdrawBody => 'இதன் பிறகு யாரும் இதை அனுமதிக்க முடியாது.';

  @override
  String get approvalsTitle => 'விடுப்பு & கோரிக்கைகள்';

  @override
  String get approvalsSubtitle => 'அனுமதிக்க வேண்டிய விடுப்பு, பணம், சாப்பாடு';

  @override
  String approvalsWaitingCount(int count) {
    return '$count உங்களுக்காகக் காத்திருக்கின்றன';
  }

  @override
  String get approvalsWaitingForYou => 'உங்களுக்காகக் காத்திருப்பவை';

  @override
  String get approvalsEmpty => 'இங்கே எதுவும் இல்லை.';

  @override
  String get myLeaveTitle => 'என் விடுப்பு';

  @override
  String get leaveTitle => 'விடுப்பு';

  @override
  String get leaveNewTitle => 'விடுப்பு கேள்';

  @override
  String get leaveType => 'விடுப்பு வகை';

  @override
  String get leaveTypeSick => 'உடல்நலக் குறைவு';

  @override
  String get leaveTypeCasual => 'சாதாரண';

  @override
  String get leaveTypeOther => 'மற்றவை';

  @override
  String get leaveFrom => 'முதல் நாள்';

  @override
  String get leaveTo => 'கடைசி நாள்';

  @override
  String get leaveToBeforeFrom => 'கடைசி நாள் முதல் நாளுக்கு முன் இருக்க முடியாது.';

  @override
  String get leaveReason => 'காரணம்';

  @override
  String get leaveWhen => 'எப்போது';

  @override
  String leaveDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count நாட்கள்', one: '1 நாள்');
    return '$_temp0';
  }

  @override
  String get leaveEmpty => 'இன்னும் விடுப்பு கேட்கவில்லை.';

  @override
  String get staffRequestTitle => 'கோரிக்கை';

  @override
  String get staffRequestsEmpty => 'இன்னும் பணம் அல்லது சாப்பாடு கேட்கவில்லை.';

  @override
  String get moneyNewTitle => 'பணம் கேள்';

  @override
  String get moneyAmount => 'தொகை';

  @override
  String get moneyAmountHelper => 'சம்பளத்தில் முன்பணம்';

  @override
  String moneyAdvance(String amount) {
    return '$amount முன்பணம்';
  }

  @override
  String get foodNewTitle => 'சாப்பாடு கேள்';

  @override
  String get foodDay => 'நாள்';

  @override
  String get foodMeal => 'உணவு வேளை';

  @override
  String foodMealOn(String meal, String date) {
    return '$date அன்று $meal';
  }

  @override
  String get mealBreakfast => 'காலை உணவு';

  @override
  String get mealLunch => 'மதிய உணவு';

  @override
  String get mealDinner => 'இரவு உணவு';

  @override
  String get vehiclesTitle => 'வாகனங்கள்';

  @override
  String get vehiclesSubtitle => 'நிறுவன பைக்குகள், யாரிடம் உள்ளன';

  @override
  String vehiclesRepairWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பழுது கோரிக்கைகள் காத்திருக்கின்றன',
      one: '1 பழுது கோரிக்கை காத்திருக்கிறது',
    );
    return '$_temp0';
  }

  @override
  String get vehiclesSearch => 'வாகனம் அல்லது நபரைத் தேடு';

  @override
  String get vehiclesFilterGiven => 'கொடுக்கப்பட்டவை';

  @override
  String get vehiclesFilterFree => 'காலியானவை';

  @override
  String get vehiclesEmpty => 'இங்கே வாகனங்கள் இல்லை.';

  @override
  String get vehicleTitle => 'வாகனம்';

  @override
  String get vehicleNewTitle => 'வாகனம் சேர்';

  @override
  String get vehicleEditTitle => 'வாகனத்தைத் திருத்து';

  @override
  String get vehicleType => 'வாகன வகை';

  @override
  String get vehicleTypeBike => 'பைக்';

  @override
  String get vehicleTypeScooter => 'ஸ்கூட்டர்';

  @override
  String get vehicleTypeCar => 'கார்';

  @override
  String get vehicleTypeVan => 'வேன்';

  @override
  String get vehicleTypeOther => 'மற்றவை';

  @override
  String get vehicleRegistration => 'பதிவு எண்';

  @override
  String get vehicleRegistrationHelper => 'நம்பர் பிளேட்டில் உள்ளபடி';

  @override
  String get vehicleMakeModel => 'நிறுவனம் மற்றும் மாடல்';

  @override
  String get vehicleMakeModelHelper => 'எ.கா. ஹீரோ ஸ்ப்ளெண்டர் பிளஸ்';

  @override
  String get vehicleSave => 'வாகனத்தைச் சேமி';

  @override
  String vehicleSaved(String code) {
    return '$code சேமிக்கப்பட்டது';
  }

  @override
  String vehicleWith(String name) {
    return '$name இடம்';
  }

  @override
  String get vehicleFree => 'யாரிடமும் இல்லை';

  @override
  String get vehicleOutOfUse => 'பயன்பாட்டில் இல்லை';

  @override
  String get vehicleHolder => 'யாரிடம்';

  @override
  String vehicleSince(String date) {
    return '$date முதல்';
  }

  @override
  String get vehicleGive => 'ஒருவருக்குக் கொடு';

  @override
  String vehicleGiveTitle(String vehicle) {
    return '$vehicle ஐக் கொடு';
  }

  @override
  String vehicleGiveToTitle(String name) {
    return '$name க்கு வாகனம் கொடு';
  }

  @override
  String get vehicleGiveTo => 'யாருக்குக் கொடுக்க';

  @override
  String get vehicleChoose => 'வாகனம்';

  @override
  String get vehicleGivenOn => 'கொடுத்த தேதி';

  @override
  String get vehicleNoFree => 'காலியான வாகனம் இல்லை. ஒன்றைச் சேர்க்கவும், அல்லது முதலில் ஒன்றைத் திரும்பப் பெறவும்.';

  @override
  String get vehicleGiveSave => 'வாகனம் கொடு';

  @override
  String vehicleGivenTo(String vehicle, String name) {
    return '$vehicle $name க்குக் கொடுக்கப்பட்டது';
  }

  @override
  String get vehicleTakeBack => 'திரும்பப் பெறு';

  @override
  String vehicleTakeBackTitle(String vehicle) {
    return '$vehicle ஐத் திரும்பப் பெறு';
  }

  @override
  String vehicleTakeBackFrom(String name) {
    return '$name இடமிருந்து';
  }

  @override
  String get vehicleReturnedOn => 'திரும்பிய தேதி';

  @override
  String vehicleTakenBack(String vehicle) {
    return '$vehicle திரும்பப் பெறப்பட்டது';
  }

  @override
  String get vehicleHistory => 'யாரிடம் இருந்தது';

  @override
  String get vehicleHistoryEmpty => 'இன்னும் யாருக்கும் கொடுக்கப்படவில்லை.';

  @override
  String vehicleHistoryRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String vehicleHistoryNow(String from) {
    return '$from – இப்போது வரை';
  }

  @override
  String get vehicleMarkOutOfUse => 'பயன்பாட்டிலிருந்து நீக்கு';

  @override
  String vehicleMarkOutOfUseTitle(String vehicle) {
    return '$vehicle ஐப் பயன்பாட்டிலிருந்து நீக்கவா?';
  }

  @override
  String get vehicleMarkOutOfUseBody => 'இனி யாருக்கும் கொடுக்க முடியாது. வரலாறு வைக்கப்படும்.';

  @override
  String get vehicleBringBack => 'மீண்டும் பயன்பாட்டுக்குக் கொண்டு வா';

  @override
  String vehicleMarkedOutOfUse(String vehicle) {
    return '$vehicle பயன்பாட்டில் இல்லை';
  }

  @override
  String vehicleBackInUse(String vehicle) {
    return '$vehicle மீண்டும் பயன்பாட்டில் உள்ளது';
  }

  @override
  String get vehicleRepairs => 'பழுது பணம்';

  @override
  String get vehicleRepairsEmpty => 'பழுது பணம் கேட்கப்படவில்லை.';

  @override
  String get myVehicleTitle => 'என் வாகனம்';

  @override
  String get repairTitle => 'பழுது பணம்';

  @override
  String get repairAsk => 'பழுது பணம் கேள்';

  @override
  String get repairAmount => 'தொகை';

  @override
  String get repairAmountHelper => 'பழுதுக்கு ஆகும் செலவு';

  @override
  String get repairWhat => 'என்ன பழுது பார்க்க வேண்டும்?';

  @override
  String repairMoney(String amount) {
    return 'பழுதுக்கு $amount';
  }

  @override
  String get repairMine => 'என் பழுது கோரிக்கைகள்';

  @override
  String get repairNoVehicle => 'இப்போது உங்களிடம் நிறுவன வாகனம் இல்லை.';

  @override
  String get requestsTabRepair => 'பைக் பழுது';

  @override
  String get requestKindRepair => 'பைக் பழுது';

  @override
  String get requestKindRepairHint => 'நிறுவன வாகனத்தைப் பழுது பார்க்கப் பணம்';

  @override
  String get personVehicle => 'நிறுவன வாகனம்';

  @override
  String get personNoVehicle => 'நிறுவன வாகனம் இல்லை';

  @override
  String get personGiveVehicle => 'வாகனம் கொடு';

  @override
  String get approvalsSubtitleAdmin => 'அனுமதிக்க வேண்டிய விடுப்பு, பணம், சாப்பாடு, பைக் பழுது';

  @override
  String get languageTitle => 'மொழி';

  @override
  String get localStaffAdd => 'உள்ளூர் தொழிலாளர் சேர்';

  @override
  String get localStaffAddHint => 'ஆப் இல்லாத தொழிலாளர்களுக்கு. அவர்களின் வருகையை நீங்கள் இங்கே பதிவு செய்வீர்கள்.';

  @override
  String localStaffAdded(String name) {
    return '$name சைட்டில் சேர்க்கப்பட்டார்.';
  }

  @override
  String get localStaffNoApp => 'ஆப் இல்லை';

  @override
  String get localStaffRemove => 'சைட்டிலிருந்து நீக்கு';

  @override
  String localStaffRemoveTitle(String name) {
    return '$name ஐ நீக்கவா?';
  }

  @override
  String get localStaffRemoveMessage => 'அவர் இனி இந்த சைட்டில் இருக்க மாட்டார்.';

  @override
  String localStaffRemoved(String name) {
    return '$name சைட்டிலிருந்து நீக்கப்பட்டார்.';
  }

  @override
  String get localStaffMarkedBy => 'ஆப் இல்லை: வருகையை இன்ஜினியர் பதிவு செய்வார்.';

  @override
  String get attendanceMark => 'வருகை பதிவு செய்';

  @override
  String get attendanceSaved => 'வருகை சேமிக்கப்பட்டது.';

  @override
  String get staffRequestFor => 'யாருக்காக';

  @override
  String get staffRequestForMe => 'எனக்காக';

  @override
  String get staffRequestSite => 'சைட்';

  @override
  String staffRequestAskedBy(String name) {
    return '$name கேட்டார்';
  }

  @override
  String get requestKindMoneyHintEngineer => 'உங்களுக்கோ உங்கள் சைட் தொழிலாளருக்கோ முன்பணம்';

  @override
  String get requestKindFoodHintEngineer => 'உங்களுக்கோ உங்கள் சைட் தொழிலாளருக்கோ சாப்பாடு';

  @override
  String get slotCheckIn => 'செக் இன்';

  @override
  String get slotCheckOut => 'செக் அவுட்';

  @override
  String get shiftPhotosTitle => 'செக் இன், செக் அவுட் புகைப்படங்கள்';

  @override
  String get shiftPhotoWhenCheckIn => 'செக் இன் செய்யும்போது எடுக்கப்படும்.';

  @override
  String get shiftPhotoWhenCheckOut => 'செக் அவுட் செய்யும்போது எடுக்கப்படும்.';

  @override
  String get shiftPhotoNotSent => 'புகைப்படம் அனுப்பப்படவில்லை. இப்போது எடுக்கவும்.';

  @override
  String get shiftNoteLabel => 'குறிப்பு (விருப்பம்)';

  @override
  String get shiftChooseSite => 'இப்போது எந்த சைட்டில் வேலை செய்கிறீர்கள்?';

  @override
  String get shiftChooseSiteRequired => 'முதலில் சைட்டைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get shiftSendPhoto => 'புகைப்படம் அனுப்பு';

  @override
  String get shiftPhotoNeeded => 'செக் இன் அல்லது செக் அவுட் செய்ய புகைப்படம் எடுக்கவும்.';

  @override
  String get staffYourSites => 'உங்கள் சைட்கள்';

  @override
  String get attendanceSinceYesterday => 'நேற்றிலிருந்து (இரவு வேலை)';

  @override
  String get personAddSite => 'இன்னொரு சைட் சேர்';

  @override
  String attendanceAtSite(String site) {
    return '$site சைட்டில்';
  }

  @override
  String boardElsewhere(String site) {
    return 'இன்று $site சைட்டில்';
  }
}
