import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ml.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ml'),
  ];

  /// No description provided for @enter.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get enter;

  /// No description provided for @your.
  ///
  /// In en, this message translates to:
  /// **'Your'**
  String get your;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'St. Mary\'s Parish'**
  String get appName;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtp;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @memberId.
  ///
  /// In en, this message translates to:
  /// **'Member ID'**
  String get memberId;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'email'**
  String get email;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language.'**
  String get chooseLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @malayalam.
  ///
  /// In en, this message translates to:
  /// **'മലയാളം'**
  String get malayalam;

  /// No description provided for @mobileNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Registered mobile number'**
  String get mobileNumberHint;

  /// No description provided for @verifyNumber.
  ///
  /// In en, this message translates to:
  /// **'Verify your number'**
  String get verifyNumber;

  /// No description provided for @enterOtpDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to your registered mobile number.'**
  String get enterOtpDescription;

  /// No description provided for @verifyContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify & Continue'**
  String get verifyContinue;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @dontYouHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t you have an account?'**
  String get dontYouHaveAnAccount;

  /// No description provided for @familyRegistration.
  ///
  /// In en, this message translates to:
  /// **'Family Registration Request'**
  String get familyRegistration;

  /// No description provided for @newMemberRegistration.
  ///
  /// In en, this message translates to:
  /// **'New member registration'**
  String get newMemberRegistration;

  /// No description provided for @pendingVerification.
  ///
  /// In en, this message translates to:
  /// **'Your request remains pending until verified by the Parish Office Clerk.'**
  String get pendingVerification;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter full name'**
  String get enterFullName;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @registeredMobile.
  ///
  /// In en, this message translates to:
  /// **'Registered mobile'**
  String get registeredMobile;

  /// No description provided for @houseName.
  ///
  /// In en, this message translates to:
  /// **'House name (Veettu Peru)'**
  String get houseName;

  /// No description provided for @enterHouseName.
  ///
  /// In en, this message translates to:
  /// **'Enter house name'**
  String get enterHouseName;

  /// No description provided for @wardUnit.
  ///
  /// In en, this message translates to:
  /// **'Ward / Unit'**
  String get wardUnit;

  /// No description provided for @selectWard.
  ///
  /// In en, this message translates to:
  /// **'Select ward'**
  String get selectWard;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @currentAddress.
  ///
  /// In en, this message translates to:
  /// **'Current residential address'**
  String get currentAddress;

  /// No description provided for @familyMembers.
  ///
  /// In en, this message translates to:
  /// **'Family members'**
  String get familyMembers;

  /// No description provided for @familyMembersHint.
  ///
  /// In en, this message translates to:
  /// **'Names and relationships'**
  String get familyMembersHint;

  /// No description provided for @submitRegistration.
  ///
  /// In en, this message translates to:
  /// **'Submit Registration Request'**
  String get submitRegistration;

  /// No description provided for @requiredFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all the fields'**
  String get requiredFields;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @secondSundayAdvent.
  ///
  /// In en, this message translates to:
  /// **'Second Sunday of Advent'**
  String get secondSundayAdvent;

  /// No description provided for @peaceBeWithYou.
  ///
  /// In en, this message translates to:
  /// **'Peace be with you, {name}'**
  String peaceBeWithYou(String name);

  /// No description provided for @stayConnected.
  ///
  /// In en, this message translates to:
  /// **'Stay connected with your parish and community.'**
  String get stayConnected;

  /// No description provided for @liveHolyQurbana.
  ///
  /// In en, this message translates to:
  /// **'LIVE NOW · HOLY QURBANA'**
  String get liveHolyQurbana;

  /// No description provided for @joinLiveCelebration.
  ///
  /// In en, this message translates to:
  /// **'Join the live celebration from the parish church.'**
  String get joinLiveCelebration;

  /// No description provided for @watchLive.
  ///
  /// In en, this message translates to:
  /// **'Watch Live'**
  String get watchLive;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick access'**
  String get quickAccess;

  /// No description provided for @digitalMemberId.
  ///
  /// In en, this message translates to:
  /// **'Digital Member ID'**
  String get digitalMemberId;

  /// No description provided for @qrMembershipCard.
  ///
  /// In en, this message translates to:
  /// **'Your QR membership card'**
  String get qrMembershipCard;

  /// No description provided for @offeringsPay.
  ///
  /// In en, this message translates to:
  /// **'Offerings & Pay'**
  String get offeringsPay;

  /// No description provided for @duesContributions.
  ///
  /// In en, this message translates to:
  /// **'Dues and contributions'**
  String get duesContributions;

  /// No description provided for @massIntentionBooking.
  ///
  /// In en, this message translates to:
  /// **'Mass Intention Booking'**
  String get massIntentionBooking;

  /// No description provided for @rememberInPrayer.
  ///
  /// In en, this message translates to:
  /// **'Remember someone in prayer'**
  String get rememberInPrayer;

  /// No description provided for @facilityRental.
  ///
  /// In en, this message translates to:
  /// **'Facility Rental Catalog'**
  String get facilityRental;

  /// No description provided for @bookHallsItems.
  ///
  /// In en, this message translates to:
  /// **'Book halls and items'**
  String get bookHallsItems;

  /// No description provided for @prayerRequests.
  ///
  /// In en, this message translates to:
  /// **'Prayer Requests'**
  String get prayerRequests;

  /// No description provided for @sharePrayerIntention.
  ///
  /// In en, this message translates to:
  /// **'Share a prayer intention'**
  String get sharePrayerIntention;

  /// No description provided for @certificateRequest.
  ///
  /// In en, this message translates to:
  /// **'Certificate Request'**
  String get certificateRequest;

  /// No description provided for @applyCertificates.
  ///
  /// In en, this message translates to:
  /// **'Apply for certificates'**
  String get applyCertificates;

  /// No description provided for @todaysMassServices.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Holy Mass & services'**
  String get todaysMassServices;

  /// No description provided for @morningHolyQurbana.
  ///
  /// In en, this message translates to:
  /// **'Morning Holy Qurbana'**
  String get morningHolyQurbana;

  /// No description provided for @mainChurch.
  ///
  /// In en, this message translates to:
  /// **'Main Church'**
  String get mainChurch;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @eveningPrayer.
  ///
  /// In en, this message translates to:
  /// **'Evening Prayer'**
  String get eveningPrayer;

  /// No description provided for @parishAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Parish announcements'**
  String get parishAnnouncements;

  /// No description provided for @parishFeastPreparation.
  ///
  /// In en, this message translates to:
  /// **'Parish Feast preparation'**
  String get parishFeastPreparation;

  /// No description provided for @volunteerMeeting.
  ///
  /// In en, this message translates to:
  /// **'Volunteer coordination meeting · Parish Hall'**
  String get volunteerMeeting;

  /// No description provided for @newLabel.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newLabel;

  /// No description provided for @obituaryNotice.
  ///
  /// In en, this message translates to:
  /// **'Obituary notice'**
  String get obituaryNotice;

  /// No description provided for @prayerfulRemembrance.
  ///
  /// In en, this message translates to:
  /// **'Prayerful remembrance and funeral details'**
  String get prayerfulRemembrance;

  /// No description provided for @notice.
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get notice;

  /// No description provided for @greetings.
  ///
  /// In en, this message translates to:
  /// **'Greetings'**
  String get greetings;

  /// No description provided for @birthdayWishes.
  ///
  /// In en, this message translates to:
  /// **'Birthday wishes'**
  String get birthdayWishes;

  /// No description provided for @birthdayBlessings.
  ///
  /// In en, this message translates to:
  /// **'Wishing you blessings on your special day 🎂'**
  String get birthdayBlessings;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @media.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get media;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @notificationInbox.
  ///
  /// In en, this message translates to:
  /// **'Notification Inbox'**
  String get notificationInbox;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @notices.
  ///
  /// In en, this message translates to:
  /// **'Notices'**
  String get notices;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @liveAndMedia.
  ///
  /// In en, this message translates to:
  /// **'Live & Media'**
  String get liveAndMedia;

  /// No description provided for @memberServices.
  ///
  /// In en, this message translates to:
  /// **'St. Mary\'s Parish · Member services'**
  String get memberServices;

  /// No description provided for @liveStream.
  ///
  /// In en, this message translates to:
  /// **'LIVE STREAM'**
  String get liveStream;

  /// No description provided for @worshipTogether.
  ///
  /// In en, this message translates to:
  /// **'Worship together'**
  String get worshipTogether;

  /// No description provided for @watchParishServices.
  ///
  /// In en, this message translates to:
  /// **'Watch parish services and explore recorded messages.'**
  String get watchParishServices;

  /// No description provided for @liveNowHolyQurbana.
  ///
  /// In en, this message translates to:
  /// **'Live now · Holy Qurbana'**
  String get liveNowHolyQurbana;

  /// No description provided for @watchCurrentStream.
  ///
  /// In en, this message translates to:
  /// **'Watch the current stream'**
  String get watchCurrentStream;

  /// No description provided for @exploreMedia.
  ///
  /// In en, this message translates to:
  /// **'Explore media'**
  String get exploreMedia;

  /// No description provided for @recordedSermons.
  ///
  /// In en, this message translates to:
  /// **'Recorded Sermons'**
  String get recordedSermons;

  /// No description provided for @pastServicesAndTalks.
  ///
  /// In en, this message translates to:
  /// **'Past services and talks'**
  String get pastServicesAndTalks;

  /// No description provided for @audioPrayerLibrary.
  ///
  /// In en, this message translates to:
  /// **'Audio Prayer Library'**
  String get audioPrayerLibrary;

  /// No description provided for @prayersAndNovenas.
  ///
  /// In en, this message translates to:
  /// **'Prayers and novenas'**
  String get prayersAndNovenas;

  /// No description provided for @upcomingStreams.
  ///
  /// In en, this message translates to:
  /// **'Upcoming streams'**
  String get upcomingStreams;

  /// No description provided for @parishNovena.
  ///
  /// In en, this message translates to:
  /// **'Parish Novena'**
  String get parishNovena;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @annualParishFeast.
  ///
  /// In en, this message translates to:
  /// **'Annual Parish Feast'**
  String get annualParishFeast;

  /// No description provided for @nextSunday.
  ///
  /// In en, this message translates to:
  /// **'Next Sunday'**
  String get nextSunday;

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get remindMe;

  /// No description provided for @recordedVideoArchive.
  ///
  /// In en, this message translates to:
  /// **'Recorded video archive'**
  String get recordedVideoArchive;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchSermonsHint.
  ///
  /// In en, this message translates to:
  /// **'Date, priest / preacher or event tag'**
  String get searchSermonsHint;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @noSermonsFound.
  ///
  /// In en, this message translates to:
  /// **'No sermons found'**
  String get noSermonsFound;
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
      <String>['en', 'ml'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ml':
      return AppLocalizationsMl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
