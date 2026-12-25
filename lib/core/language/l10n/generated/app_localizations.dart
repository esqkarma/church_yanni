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
  /// **'Registration Request'**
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
  /// **'House name'**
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

  /// No description provided for @pleaseEnterThe6DigitVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 6-digit verification code'**
  String get pleaseEnterThe6DigitVerificationCode;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {time}'**
  String resendCodeIn(String time);

  /// No description provided for @enterYourMemberIdOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your Member ID or Email'**
  String get enterYourMemberIdOrEmail;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @ward1.
  ///
  /// In en, this message translates to:
  /// **'ward 1'**
  String get ward1;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @father.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get father;

  /// No description provided for @mother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get mother;

  /// No description provided for @husband.
  ///
  /// In en, this message translates to:
  /// **'Husband'**
  String get husband;

  /// No description provided for @wife.
  ///
  /// In en, this message translates to:
  /// **'Wife'**
  String get wife;

  /// No description provided for @son.
  ///
  /// In en, this message translates to:
  /// **'Son'**
  String get son;

  /// No description provided for @daughter.
  ///
  /// In en, this message translates to:
  /// **'Daughter'**
  String get daughter;

  /// No description provided for @brother.
  ///
  /// In en, this message translates to:
  /// **'Brother'**
  String get brother;

  /// No description provided for @sister.
  ///
  /// In en, this message translates to:
  /// **'Sister'**
  String get sister;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get personalDetails;

  /// No description provided for @enterYourPersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'Enter your personal information.'**
  String get enterYourPersonalInformation;

  /// No description provided for @addAddressDetails.
  ///
  /// In en, this message translates to:
  /// **'Add address details'**
  String get addAddressDetails;

  /// No description provided for @provideYourResidentialInformation.
  ///
  /// In en, this message translates to:
  /// **'Provide your residential information.'**
  String get provideYourResidentialInformation;

  /// No description provided for @addFamilyMembers.
  ///
  /// In en, this message translates to:
  /// **'Add family members'**
  String get addFamilyMembers;

  /// No description provided for @registerTheMembersOfYourFamily.
  ///
  /// In en, this message translates to:
  /// **'Register the members of your family.'**
  String get registerTheMembersOfYourFamily;

  /// No description provided for @familyMember.
  ///
  /// In en, this message translates to:
  /// **'Family member'**
  String get familyMember;

  /// No description provided for @enterMemberName.
  ///
  /// In en, this message translates to:
  /// **'Enter member name'**
  String get enterMemberName;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @selectGender.
  ///
  /// In en, this message translates to:
  /// **'Select gender'**
  String get selectGender;

  /// No description provided for @relationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get relationship;

  /// No description provided for @selectRelationship.
  ///
  /// In en, this message translates to:
  /// **'Select relationship'**
  String get selectRelationship;

  /// No description provided for @addMember.
  ///
  /// In en, this message translates to:
  /// **'Add member'**
  String get addMember;

  /// No description provided for @registrationStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of 3'**
  String registrationStep(int step);

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @primaryMember.
  ///
  /// In en, this message translates to:
  /// **'Primary member'**
  String get primaryMember;

  /// No description provided for @familyMemberCount.
  ///
  /// In en, this message translates to:
  /// **'{count} family members'**
  String familyMemberCount(int count);

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @allGroups.
  ///
  /// In en, this message translates to:
  /// **'All groups'**
  String get allGroups;

  /// No description provided for @allWards.
  ///
  /// In en, this message translates to:
  /// **'All wards'**
  String get allWards;

  /// No description provided for @parishBloodDonors.
  ///
  /// In en, this message translates to:
  /// **'Parish blood donors'**
  String get parishBloodDonors;

  /// No description provided for @onlyMembersWhoOptedInAreListed.
  ///
  /// In en, this message translates to:
  /// **'Only members who opted in are listed.'**
  String get onlyMembersWhoOptedInAreListed;

  /// No description provided for @bloodGroup.
  ///
  /// In en, this message translates to:
  /// **'Blood group'**
  String get bloodGroup;

  /// No description provided for @ward.
  ///
  /// In en, this message translates to:
  /// **'Ward'**
  String get ward;

  /// No description provided for @ward12.
  ///
  /// In en, this message translates to:
  /// **'Ward 1'**
  String get ward12;

  /// No description provided for @ward2.
  ///
  /// In en, this message translates to:
  /// **'Ward 2'**
  String get ward2;

  /// No description provided for @ward3.
  ///
  /// In en, this message translates to:
  /// **'Ward 3'**
  String get ward3;

  /// No description provided for @ward4.
  ///
  /// In en, this message translates to:
  /// **'Ward 4'**
  String get ward4;

  /// No description provided for @optedIn.
  ///
  /// In en, this message translates to:
  /// **'Opted in'**
  String get optedIn;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get list;

  /// No description provided for @parishCalendar.
  ///
  /// In en, this message translates to:
  /// **'Parish calendar'**
  String get parishCalendar;

  /// No description provided for @upcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get upcomingEvents;

  /// No description provided for @holyQurbana.
  ///
  /// In en, this message translates to:
  /// **'Holy Qurbana'**
  String get holyQurbana;

  /// No description provided for @daily630Am.
  ///
  /// In en, this message translates to:
  /// **'Daily · 6:30 AM'**
  String get daily630Am;

  /// No description provided for @mass.
  ///
  /// In en, this message translates to:
  /// **'Mass'**
  String get mass;

  /// No description provided for @wardPrayerMeeting.
  ///
  /// In en, this message translates to:
  /// **'Ward prayer meeting'**
  String get wardPrayerMeeting;

  /// No description provided for @ward2700Pm.
  ///
  /// In en, this message translates to:
  /// **'Ward 2 · 7:00 PM'**
  String get ward2700Pm;

  /// No description provided for @cemeteryFamilyVault.
  ///
  /// In en, this message translates to:
  /// **'Cemetery & Family Vault'**
  String get cemeteryFamilyVault;

  /// No description provided for @stMarySParishMemberServices.
  ///
  /// In en, this message translates to:
  /// **'St. Mary’s Parish · Member services'**
  String get stMarySParishMemberServices;

  /// No description provided for @familyCemeteryRecords.
  ///
  /// In en, this message translates to:
  /// **'Family cemetery records'**
  String get familyCemeteryRecords;

  /// No description provided for @allocatedFamilyGraveVault.
  ///
  /// In en, this message translates to:
  /// **'Allocated family grave / vault'**
  String get allocatedFamilyGraveVault;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @vaultNumber.
  ///
  /// In en, this message translates to:
  /// **'Vault number'**
  String get vaultNumber;

  /// No description provided for @blockB024.
  ///
  /// In en, this message translates to:
  /// **'Block B · 024'**
  String get blockB024;

  /// No description provided for @blockLocation.
  ///
  /// In en, this message translates to:
  /// **'Block location'**
  String get blockLocation;

  /// No description provided for @northSection.
  ///
  /// In en, this message translates to:
  /// **'North section'**
  String get northSection;

  /// No description provided for @renewalMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Renewal / maintenance'**
  String get renewalMaintenance;

  /// No description provided for @upToDate.
  ///
  /// In en, this message translates to:
  /// **'Up to date'**
  String get upToDate;

  /// No description provided for @burialRecords.
  ///
  /// In en, this message translates to:
  /// **'Burial records'**
  String get burialRecords;

  /// No description provided for @burialDate14May2018.
  ///
  /// In en, this message translates to:
  /// **'Burial date · 14 May 2018'**
  String get burialDate14May2018;

  /// No description provided for @burialDate03Jan2022.
  ///
  /// In en, this message translates to:
  /// **'Burial date · 03 Jan 2022'**
  String get burialDate03Jan2022;

  /// No description provided for @familyMemberRecord.
  ///
  /// In en, this message translates to:
  /// **'Family member record'**
  String get familyMemberRecord;

  /// No description provided for @baptismCertificate.
  ///
  /// In en, this message translates to:
  /// **'Baptism Certificate'**
  String get baptismCertificate;

  /// No description provided for @digitalPdfDownload.
  ///
  /// In en, this message translates to:
  /// **'Digital PDF download'**
  String get digitalPdfDownload;

  /// No description provided for @applyForACertificate.
  ///
  /// In en, this message translates to:
  /// **'Apply for a certificate'**
  String get applyForACertificate;

  /// No description provided for @certificateType.
  ///
  /// In en, this message translates to:
  /// **'Certificate type'**
  String get certificateType;

  /// No description provided for @firstHolyCommunionCertificate.
  ///
  /// In en, this message translates to:
  /// **'First Holy Communion Certificate'**
  String get firstHolyCommunionCertificate;

  /// No description provided for @confirmationCertificate.
  ///
  /// In en, this message translates to:
  /// **'Confirmation Certificate'**
  String get confirmationCertificate;

  /// No description provided for @marriageCertificate.
  ///
  /// In en, this message translates to:
  /// **'Marriage Certificate'**
  String get marriageCertificate;

  /// No description provided for @personName.
  ///
  /// In en, this message translates to:
  /// **'Person name'**
  String get personName;

  /// No description provided for @purpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get purpose;

  /// No description provided for @marriagePreparationPassportVisaSchoolAdmission.
  ///
  /// In en, this message translates to:
  /// **'Marriage preparation, Passport / Visa, School admission'**
  String get marriagePreparationPassportVisaSchoolAdmission;

  /// No description provided for @deliveryPreference.
  ///
  /// In en, this message translates to:
  /// **'Delivery preference'**
  String get deliveryPreference;

  /// No description provided for @physicalCopyFromParishOffice.
  ///
  /// In en, this message translates to:
  /// **'Physical copy from parish office'**
  String get physicalCopyFromParishOffice;

  /// No description provided for @additionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Additional details'**
  String get additionalDetails;

  /// No description provided for @optionalInformation.
  ///
  /// In en, this message translates to:
  /// **'Optional information'**
  String get optionalInformation;

  /// No description provided for @submitCertificateApplication.
  ///
  /// In en, this message translates to:
  /// **'Submit Certificate Application'**
  String get submitCertificateApplication;

  /// No description provided for @approvedAndDigitallySignedCertificatesWillBeNotifiedAndAvailab.
  ///
  /// In en, this message translates to:
  /// **'Approved and digitally signed certificates will be notified and available for download.'**
  String get approvedAndDigitallySignedCertificatesWillBeNotifiedAndAvailab;

  /// No description provided for @eventDetailsRegistration.
  ///
  /// In en, this message translates to:
  /// **'Event Details & Registration'**
  String get eventDetailsRegistration;

  /// No description provided for @parishEvent.
  ///
  /// In en, this message translates to:
  /// **'PARISH EVENT'**
  String get parishEvent;

  /// No description provided for @annualParishRetreat.
  ///
  /// In en, this message translates to:
  /// **'Annual Parish Retreat'**
  String get annualParishRetreat;

  /// No description provided for @faithFellowshipAndReflectionParishHall.
  ///
  /// In en, this message translates to:
  /// **'Faith, fellowship and reflection · Parish Hall'**
  String get faithFellowshipAndReflectionParishHall;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @label20Dec2026.
  ///
  /// In en, this message translates to:
  /// **'20 Dec 2026'**
  String get label20Dec2026;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @label900Am400Pm.
  ///
  /// In en, this message translates to:
  /// **'9:00 AM – 4:00 PM'**
  String get label900Am400Pm;

  /// No description provided for @venue.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get venue;

  /// No description provided for @parishAuditorium.
  ///
  /// In en, this message translates to:
  /// **'Parish Auditorium'**
  String get parishAuditorium;

  /// No description provided for @registerFamilyMembersToGenerateAnEntryPassQrCode.
  ///
  /// In en, this message translates to:
  /// **'Register family members to generate an entry pass QR code.'**
  String get registerFamilyMembersToGenerateAnEntryPassQrCode;

  /// No description provided for @registerForEvent.
  ///
  /// In en, this message translates to:
  /// **'Register for Event'**
  String get registerForEvent;

  /// No description provided for @yourEntryPass.
  ///
  /// In en, this message translates to:
  /// **'Your entry pass'**
  String get yourEntryPass;

  /// No description provided for @qrPassAppearsAfterRegistration.
  ///
  /// In en, this message translates to:
  /// **'QR pass appears after registration'**
  String get qrPassAppearsAfterRegistration;

  /// No description provided for @bookingDetails.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingDetails;

  /// No description provided for @myFacilityBooking.
  ///
  /// In en, this message translates to:
  /// **'My facility booking'**
  String get myFacilityBooking;

  /// No description provided for @weddingReception18Dec2026.
  ///
  /// In en, this message translates to:
  /// **'Wedding Reception · 18 Dec 2026'**
  String get weddingReception18Dec2026;

  /// No description provided for @pendingApproval.
  ///
  /// In en, this message translates to:
  /// **'Pending Approval'**
  String get pendingApproval;

  /// No description provided for @rent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get rent;

  /// No description provided for @securityDeposit.
  ///
  /// In en, this message translates to:
  /// **'Security deposit'**
  String get securityDeposit;

  /// No description provided for @advancePaid.
  ///
  /// In en, this message translates to:
  /// **'Advance paid'**
  String get advancePaid;

  /// No description provided for @bookingStatus.
  ///
  /// In en, this message translates to:
  /// **'Booking status'**
  String get bookingStatus;

  /// No description provided for @currentStatus.
  ///
  /// In en, this message translates to:
  /// **'Current status'**
  String get currentStatus;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @nextStatusWhenUpdated.
  ///
  /// In en, this message translates to:
  /// **'Next status when updated'**
  String get nextStatusWhenUpdated;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @depositRefunded.
  ///
  /// In en, this message translates to:
  /// **'Deposit Refunded'**
  String get depositRefunded;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// No description provided for @weddingReception.
  ///
  /// In en, this message translates to:
  /// **'Wedding Reception'**
  String get weddingReception;

  /// No description provided for @facilityBooking.
  ///
  /// In en, this message translates to:
  /// **'Facility Booking'**
  String get facilityBooking;

  /// No description provided for @bookingRequest.
  ///
  /// In en, this message translates to:
  /// **'Booking request'**
  String get bookingRequest;

  /// No description provided for @bookingDate.
  ///
  /// In en, this message translates to:
  /// **'Booking date'**
  String get bookingDate;

  /// No description provided for @ddMmYyyy.
  ///
  /// In en, this message translates to:
  /// **'dd - mm - yyyy'**
  String get ddMmYyyy;

  /// No description provided for @facilityItem.
  ///
  /// In en, this message translates to:
  /// **'Facility / item'**
  String get facilityItem;

  /// No description provided for @miniHall.
  ///
  /// In en, this message translates to:
  /// **'Mini Hall'**
  String get miniHall;

  /// No description provided for @parishGround.
  ///
  /// In en, this message translates to:
  /// **'Parish Ground'**
  String get parishGround;

  /// No description provided for @timeSlot.
  ///
  /// In en, this message translates to:
  /// **'Time slot'**
  String get timeSlot;

  /// No description provided for @afternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get afternoon;

  /// No description provided for @evening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// No description provided for @fullDay.
  ///
  /// In en, this message translates to:
  /// **'Full Day'**
  String get fullDay;

  /// No description provided for @eventPurpose.
  ///
  /// In en, this message translates to:
  /// **'Event purpose'**
  String get eventPurpose;

  /// No description provided for @familyGathering.
  ///
  /// In en, this message translates to:
  /// **'Family Gathering'**
  String get familyGathering;

  /// No description provided for @parishEvent2.
  ///
  /// In en, this message translates to:
  /// **'Parish Event'**
  String get parishEvent2;

  /// No description provided for @seminarMeeting.
  ///
  /// In en, this message translates to:
  /// **'Seminar / Meeting'**
  String get seminarMeeting;

  /// No description provided for @expectedAttendance.
  ///
  /// In en, this message translates to:
  /// **'Expected attendance'**
  String get expectedAttendance;

  /// No description provided for @numberOfGuests.
  ///
  /// In en, this message translates to:
  /// **'Number of guests'**
  String get numberOfGuests;

  /// No description provided for @calculatedRent.
  ///
  /// In en, this message translates to:
  /// **'Calculated rent'**
  String get calculatedRent;

  /// No description provided for @refundableSecurityDeposit.
  ///
  /// In en, this message translates to:
  /// **'Refundable security deposit'**
  String get refundableSecurityDeposit;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @hallsRentalItems.
  ///
  /// In en, this message translates to:
  /// **'Halls & rental items'**
  String get hallsRentalItems;

  /// No description provided for @searchFacilities.
  ///
  /// In en, this message translates to:
  /// **'Search facilities'**
  String get searchFacilities;

  /// No description provided for @searchHallOrItem.
  ///
  /// In en, this message translates to:
  /// **'Search hall or item'**
  String get searchHallOrItem;

  /// No description provided for @capacity400HourlyDailyTariff.
  ///
  /// In en, this message translates to:
  /// **'Capacity 400 · Hourly / daily tariff'**
  String get capacity400HourlyDailyTariff;

  /// No description provided for @capacity100HourlyDailyTariff.
  ///
  /// In en, this message translates to:
  /// **'Capacity 100 · Hourly / daily tariff'**
  String get capacity100HourlyDailyTariff;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get book;

  /// No description provided for @myFamily.
  ///
  /// In en, this message translates to:
  /// **'My family'**
  String get myFamily;

  /// No description provided for @familyIdFam0182Ward04.
  ///
  /// In en, this message translates to:
  /// **'Family ID FAM-0182 · Ward 04'**
  String get familyIdFam0182Ward04;

  /// No description provided for @head.
  ///
  /// In en, this message translates to:
  /// **'Head'**
  String get head;

  /// No description provided for @label26Sep2001.
  ///
  /// In en, this message translates to:
  /// **'26 Sep 2001'**
  String get label26Sep2001;

  /// No description provided for @parent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get parent;

  /// No description provided for @label14Feb1975.
  ///
  /// In en, this message translates to:
  /// **'14 Feb 1975'**
  String get label14Feb1975;

  /// No description provided for @sibling.
  ///
  /// In en, this message translates to:
  /// **'Sibling'**
  String get sibling;

  /// No description provided for @label08Jun2004.
  ///
  /// In en, this message translates to:
  /// **'08 Jun 2004'**
  String get label08Jun2004;

  /// No description provided for @householdDetails.
  ///
  /// In en, this message translates to:
  /// **'Household details'**
  String get householdDetails;

  /// No description provided for @kollamKeralaCurrentResidentialAddress.
  ///
  /// In en, this message translates to:
  /// **'Kollam, Kerala · Current residential address'**
  String get kollamKeralaCurrentResidentialAddress;

  /// No description provided for @requestProfileChanges.
  ///
  /// In en, this message translates to:
  /// **'Request profile changes'**
  String get requestProfileChanges;

  /// No description provided for @monthlyStatus.
  ///
  /// In en, this message translates to:
  /// **'Monthly status'**
  String get monthlyStatus;

  /// No description provided for @familySubscriptionPoriVari.
  ///
  /// In en, this message translates to:
  /// **'Family subscription · Pori / Vari'**
  String get familySubscriptionPoriVari;

  /// No description provided for @annualAmount.
  ///
  /// In en, this message translates to:
  /// **'Annual amount'**
  String get annualAmount;

  /// No description provided for @pendingArrears.
  ///
  /// In en, this message translates to:
  /// **'Pending arrears'**
  String get pendingArrears;

  /// No description provided for @january2026.
  ///
  /// In en, this message translates to:
  /// **'January 2026'**
  String get january2026;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @february2026.
  ///
  /// In en, this message translates to:
  /// **'February 2026'**
  String get february2026;

  /// No description provided for @march2026.
  ///
  /// In en, this message translates to:
  /// **'March 2026'**
  String get march2026;

  /// No description provided for @april2026.
  ///
  /// In en, this message translates to:
  /// **'April 2026'**
  String get april2026;

  /// No description provided for @may2026.
  ///
  /// In en, this message translates to:
  /// **'May 2026'**
  String get may2026;

  /// No description provided for @june2026.
  ///
  /// In en, this message translates to:
  /// **'June 2026'**
  String get june2026;

  /// No description provided for @july2026.
  ///
  /// In en, this message translates to:
  /// **'July 2026'**
  String get july2026;

  /// No description provided for @august2026.
  ///
  /// In en, this message translates to:
  /// **'August 2026'**
  String get august2026;

  /// No description provided for @september2026.
  ///
  /// In en, this message translates to:
  /// **'September 2026'**
  String get september2026;

  /// No description provided for @october2026.
  ///
  /// In en, this message translates to:
  /// **'October 2026'**
  String get october2026;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @november2026.
  ///
  /// In en, this message translates to:
  /// **'November 2026'**
  String get november2026;

  /// No description provided for @december2026.
  ///
  /// In en, this message translates to:
  /// **'December 2026'**
  String get december2026;

  /// No description provided for @payPendingDues.
  ///
  /// In en, this message translates to:
  /// **'Pay pending dues'**
  String get payPendingDues;

  /// No description provided for @thanksgiving.
  ///
  /// In en, this message translates to:
  /// **'Thanksgiving'**
  String get thanksgiving;

  /// No description provided for @morningMass630Am.
  ///
  /// In en, this message translates to:
  /// **'Morning Mass · 6:30 AM'**
  String get morningMass630Am;

  /// No description provided for @holyMassIntention.
  ///
  /// In en, this message translates to:
  /// **'Holy Mass intention'**
  String get holyMassIntention;

  /// No description provided for @kurubanaSahayamRequestAMassIntention.
  ///
  /// In en, this message translates to:
  /// **'Kurubana Sahayam · Request a Mass intention.'**
  String get kurubanaSahayamRequestAMassIntention;

  /// No description provided for @intentionType.
  ///
  /// In en, this message translates to:
  /// **'Intention type'**
  String get intentionType;

  /// No description provided for @forTheDeceased.
  ///
  /// In en, this message translates to:
  /// **'For the deceased'**
  String get forTheDeceased;

  /// No description provided for @forHealing.
  ///
  /// In en, this message translates to:
  /// **'For healing'**
  String get forHealing;

  /// No description provided for @specialIntention.
  ///
  /// In en, this message translates to:
  /// **'Special intention'**
  String get specialIntention;

  /// No description provided for @nameSToBeRemembered.
  ///
  /// In en, this message translates to:
  /// **'Name(s) to be remembered'**
  String get nameSToBeRemembered;

  /// No description provided for @enterNameS.
  ///
  /// In en, this message translates to:
  /// **'Enter name(s)'**
  String get enterNameS;

  /// No description provided for @preferredDate.
  ///
  /// In en, this message translates to:
  /// **'Preferred date'**
  String get preferredDate;

  /// No description provided for @preferredMassTime.
  ///
  /// In en, this message translates to:
  /// **'Preferred Mass time'**
  String get preferredMassTime;

  /// No description provided for @eveningMass600Pm.
  ///
  /// In en, this message translates to:
  /// **'Evening Mass · 6:00 PM'**
  String get eveningMass600Pm;

  /// No description provided for @sundayMass800Am.
  ///
  /// In en, this message translates to:
  /// **'Sunday Mass · 8:00 AM'**
  String get sundayMass800Am;

  /// No description provided for @standardParishOffering.
  ///
  /// In en, this message translates to:
  /// **'Standard parish offering'**
  String get standardParishOffering;

  /// No description provided for @amountDisplayedByParish.
  ///
  /// In en, this message translates to:
  /// **'Amount displayed by parish'**
  String get amountDisplayedByParish;

  /// No description provided for @additionalOfferingOptional.
  ///
  /// In en, this message translates to:
  /// **'Additional offering (optional)'**
  String get additionalOfferingOptional;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get enterAmount;

  /// No description provided for @continueToOfferingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Continue to Offering & Submit'**
  String get continueToOfferingSubmit;

  /// No description provided for @prayerRequests2.
  ///
  /// In en, this message translates to:
  /// **'Prayer requests'**
  String get prayerRequests2;

  /// No description provided for @unableToLoadVideo.
  ///
  /// In en, this message translates to:
  /// **'Unable to load video'**
  String get unableToLoadVideo;

  /// No description provided for @myCertificates.
  ///
  /// In en, this message translates to:
  /// **'My certificates'**
  String get myCertificates;

  /// No description provided for @approvedPdfReady.
  ///
  /// In en, this message translates to:
  /// **'Approved · PDF ready'**
  String get approvedPdfReady;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @parishMembershipNoc.
  ///
  /// In en, this message translates to:
  /// **'Parish Membership / NOC'**
  String get parishMembershipNoc;

  /// No description provided for @pendingVerification2.
  ///
  /// In en, this message translates to:
  /// **'Pending verification'**
  String get pendingVerification2;

  /// No description provided for @openSelectedPdf.
  ///
  /// In en, this message translates to:
  /// **'Open selected PDF'**
  String get openSelectedPdf;

  /// No description provided for @prayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get prayer;

  /// No description provided for @mySubmittedRequests.
  ///
  /// In en, this message translates to:
  /// **'My submitted requests'**
  String get mySubmittedRequests;

  /// No description provided for @prayerRequestFamilyHealth.
  ///
  /// In en, this message translates to:
  /// **'Prayer request · Family health'**
  String get prayerRequestFamilyHealth;

  /// No description provided for @submitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get submitted;

  /// No description provided for @massIntentionThanksgiving.
  ///
  /// In en, this message translates to:
  /// **'Mass intention ·\nThanksgiving'**
  String get massIntentionThanksgiving;

  /// No description provided for @scheduledForMass.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for Mass'**
  String get scheduledForMass;

  /// No description provided for @prayerRequestDepartedSoul.
  ///
  /// In en, this message translates to:
  /// **'Prayer request · Departed soul'**
  String get prayerRequestDepartedSoul;

  /// No description provided for @prayedFor.
  ///
  /// In en, this message translates to:
  /// **'Prayed For'**
  String get prayedFor;

  /// No description provided for @generalNotices.
  ///
  /// In en, this message translates to:
  /// **'General Notices'**
  String get generalNotices;

  /// No description provided for @parishMeetingAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Parish meeting announcement'**
  String get parishMeetingAnnouncement;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @paymentReceipts.
  ///
  /// In en, this message translates to:
  /// **'Payment & Receipts'**
  String get paymentReceipts;

  /// No description provided for @yourContributionReceiptIsReady.
  ///
  /// In en, this message translates to:
  /// **'Your contribution receipt is ready'**
  String get yourContributionReceiptIsReady;

  /// No description provided for @liveStreamAlerts.
  ///
  /// In en, this message translates to:
  /// **'Live Stream Alerts'**
  String get liveStreamAlerts;

  /// No description provided for @holyQurbanaIsLiveNow.
  ///
  /// In en, this message translates to:
  /// **'Holy Qurbana is live now'**
  String get holyQurbanaIsLiveNow;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sun;

  /// No description provided for @personalWishes.
  ///
  /// In en, this message translates to:
  /// **'Personal Wishes'**
  String get personalWishes;

  /// No description provided for @birthdayGreetingsFromYourParish.
  ///
  /// In en, this message translates to:
  /// **'Birthday greetings from your parish'**
  String get birthdayGreetingsFromYourParish;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get sat;

  /// No description provided for @monthlyAnnualFamilyContributions.
  ///
  /// In en, this message translates to:
  /// **'Monthly / Annual Family Contributions'**
  String get monthlyAnnualFamilyContributions;

  /// No description provided for @chooseOfferingCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose offering category'**
  String get chooseOfferingCategory;

  /// No description provided for @offeringType.
  ///
  /// In en, this message translates to:
  /// **'Offering type'**
  String get offeringType;

  /// No description provided for @parishFeastFund.
  ///
  /// In en, this message translates to:
  /// **'Parish Feast Fund'**
  String get parishFeastFund;

  /// No description provided for @buildingFund.
  ///
  /// In en, this message translates to:
  /// **'Building Fund'**
  String get buildingFund;

  /// No description provided for @charityOutreach.
  ///
  /// In en, this message translates to:
  /// **'Charity & Outreach'**
  String get charityOutreach;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @enterAmountInInr.
  ///
  /// In en, this message translates to:
  /// **'Enter amount in INR'**
  String get enterAmountInInr;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @paymentOptionsIncludeUpiQrScanAndPayCardsAndNetBanking.
  ///
  /// In en, this message translates to:
  /// **'Payment options include UPI, QR scan-and-pay, cards and net banking.'**
  String get paymentOptionsIncludeUpiQrScanAndPayCardsAndNetBanking;

  /// No description provided for @continueToPayment.
  ///
  /// In en, this message translates to:
  /// **'Continue to Payment'**
  String get continueToPayment;

  /// No description provided for @parishSurveyElection.
  ///
  /// In en, this message translates to:
  /// **'Parish Survey & Election'**
  String get parishSurveyElection;

  /// No description provided for @parishSurveysElections.
  ///
  /// In en, this message translates to:
  /// **'Parish surveys & elections'**
  String get parishSurveysElections;

  /// No description provided for @votingIsAvailableOnlyToEligibleMembersAndRequiresOtpVerificati.
  ///
  /// In en, this message translates to:
  /// **'Voting is available only to eligible members and requires OTP verification.'**
  String get votingIsAvailableOnlyToEligibleMembersAndRequiresOtpVerificati;

  /// No description provided for @parishCouncilElection2026.
  ///
  /// In en, this message translates to:
  /// **'Parish Council Election 2026'**
  String get parishCouncilElection2026;

  /// No description provided for @eligibleVotersOnlyVotingOpen.
  ///
  /// In en, this message translates to:
  /// **'Eligible voters only · Voting open'**
  String get eligibleVotersOnlyVotingOpen;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @parishFeedbackSurvey.
  ///
  /// In en, this message translates to:
  /// **'Parish feedback survey'**
  String get parishFeedbackSurvey;

  /// No description provided for @shareYourFeedbackAboutParishServices.
  ///
  /// In en, this message translates to:
  /// **'Share your feedback about parish services'**
  String get shareYourFeedbackAboutParishServices;

  /// No description provided for @continueWithOtpVerification.
  ///
  /// In en, this message translates to:
  /// **'Continue with OTP verification'**
  String get continueWithOtpVerification;

  /// No description provided for @houseBlessing.
  ///
  /// In en, this message translates to:
  /// **'House blessing'**
  String get houseBlessing;

  /// No description provided for @pastoralEnquiry.
  ///
  /// In en, this message translates to:
  /// **'Pastoral Enquiry'**
  String get pastoralEnquiry;

  /// No description provided for @pastoralEnquiry2.
  ///
  /// In en, this message translates to:
  /// **'Pastoral enquiry'**
  String get pastoralEnquiry2;

  /// No description provided for @requestType.
  ///
  /// In en, this message translates to:
  /// **'Request type'**
  String get requestType;

  /// No description provided for @pastoralVisit.
  ///
  /// In en, this message translates to:
  /// **'Pastoral visit'**
  String get pastoralVisit;

  /// No description provided for @confessionAppointment.
  ///
  /// In en, this message translates to:
  /// **'Confession appointment'**
  String get confessionAppointment;

  /// No description provided for @otherEnquiry.
  ///
  /// In en, this message translates to:
  /// **'Other enquiry'**
  String get otherEnquiry;

  /// No description provided for @preferredTime.
  ///
  /// In en, this message translates to:
  /// **'Preferred time'**
  String get preferredTime;

  /// No description provided for @contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact number'**
  String get contactNumber;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @shareAnyDetailsRelevantToYourRequest.
  ///
  /// In en, this message translates to:
  /// **'Share any details relevant to your request'**
  String get shareAnyDetailsRelevantToYourRequest;

  /// No description provided for @submitEnquiry.
  ///
  /// In en, this message translates to:
  /// **'Submit Enquiry'**
  String get submitEnquiry;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get scanQrCode;

  /// No description provided for @debitCreditCard.
  ///
  /// In en, this message translates to:
  /// **'Debit / Credit Card'**
  String get debitCreditCard;

  /// No description provided for @netBanking.
  ///
  /// In en, this message translates to:
  /// **'Net Banking'**
  String get netBanking;

  /// No description provided for @paymentCheckout.
  ///
  /// In en, this message translates to:
  /// **'Payment checkout'**
  String get paymentCheckout;

  /// No description provided for @parishOffering.
  ///
  /// In en, this message translates to:
  /// **'Parish offering'**
  String get parishOffering;

  /// No description provided for @generalContribution.
  ///
  /// In en, this message translates to:
  /// **'General contribution'**
  String get generalContribution;

  /// No description provided for @choosePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose payment method'**
  String get choosePaymentMethod;

  /// No description provided for @totalPayable.
  ///
  /// In en, this message translates to:
  /// **'Total payable'**
  String get totalPayable;

  /// No description provided for @pay1000.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹1,000'**
  String get pay1000;

  /// No description provided for @securePaymentFlowDemoOnly.
  ///
  /// In en, this message translates to:
  /// **'Secure payment flow · Demo only'**
  String get securePaymentFlowDemoOnly;

  /// No description provided for @paymentServices.
  ///
  /// In en, this message translates to:
  /// **'Payment services'**
  String get paymentServices;

  /// No description provided for @recentPayments.
  ///
  /// In en, this message translates to:
  /// **'Recent payments'**
  String get recentPayments;

  /// No description provided for @viewDuesMakeContributionsAndAccessReceipts.
  ///
  /// In en, this message translates to:
  /// **'View dues, make contributions and access receipts.'**
  String get viewDuesMakeContributionsAndAccessReceipts;

  /// No description provided for @pendingDues.
  ///
  /// In en, this message translates to:
  /// **'Pending dues'**
  String get pendingDues;

  /// No description provided for @familySubscription.
  ///
  /// In en, this message translates to:
  /// **'Family subscription'**
  String get familySubscription;

  /// No description provided for @paidThisYear.
  ///
  /// In en, this message translates to:
  /// **'Paid this year'**
  String get paidThisYear;

  /// No description provided for @contributionTotal.
  ///
  /// In en, this message translates to:
  /// **'Contribution total'**
  String get contributionTotal;

  /// No description provided for @subscriptionLedger.
  ///
  /// In en, this message translates to:
  /// **'Subscription Ledger'**
  String get subscriptionLedger;

  /// No description provided for @poriVariDues.
  ///
  /// In en, this message translates to:
  /// **'Pori / Vari dues'**
  String get poriVariDues;

  /// No description provided for @makeAnOffering.
  ///
  /// In en, this message translates to:
  /// **'Make an Offering'**
  String get makeAnOffering;

  /// No description provided for @fundsAndDonations.
  ///
  /// In en, this message translates to:
  /// **'Funds and donations'**
  String get fundsAndDonations;

  /// No description provided for @prayerRequest.
  ///
  /// In en, this message translates to:
  /// **'Prayer Request'**
  String get prayerRequest;

  /// No description provided for @requestForAPrayer.
  ///
  /// In en, this message translates to:
  /// **'Request for a prayer'**
  String get requestForAPrayer;

  /// No description provided for @holyMassIntention2.
  ///
  /// In en, this message translates to:
  /// **'Holy Mass Intention'**
  String get holyMassIntention2;

  /// No description provided for @allPrayerRequests.
  ///
  /// In en, this message translates to:
  /// **'All prayer requests'**
  String get allPrayerRequests;

  /// No description provided for @rentalFacilities.
  ///
  /// In en, this message translates to:
  /// **'Rental facilities'**
  String get rentalFacilities;

  /// No description provided for @rentForAnOccasion.
  ///
  /// In en, this message translates to:
  /// **'Rent for an occasion'**
  String get rentForAnOccasion;

  /// No description provided for @monthlyFamilyContribution.
  ///
  /// In en, this message translates to:
  /// **'Monthly family contribution'**
  String get monthlyFamilyContribution;

  /// No description provided for @label80001Dec2026.
  ///
  /// In en, this message translates to:
  /// **'₹800 · 01 Dec 2026'**
  String get label80001Dec2026;

  /// No description provided for @parishFeastFund2.
  ///
  /// In en, this message translates to:
  /// **'Parish feast fund'**
  String get parishFeastFund2;

  /// No description provided for @label100012Nov2026.
  ///
  /// In en, this message translates to:
  /// **'₹1,000 · 12 Nov 2026'**
  String get label100012Nov2026;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @paymentSuccessful.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT SUCCESSFUL'**
  String get paymentSuccessful;

  /// No description provided for @paymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get paymentDetails;

  /// No description provided for @generalOffering.
  ///
  /// In en, this message translates to:
  /// **'General Offering'**
  String get generalOffering;

  /// No description provided for @label05Dec2026.
  ///
  /// In en, this message translates to:
  /// **'05 Dec 2026'**
  String get label05Dec2026;

  /// No description provided for @paymentMode.
  ///
  /// In en, this message translates to:
  /// **'Payment mode'**
  String get paymentMode;

  /// No description provided for @parish.
  ///
  /// In en, this message translates to:
  /// **'Parish'**
  String get parish;

  /// No description provided for @stMarySParish.
  ///
  /// In en, this message translates to:
  /// **'St. Mary’s Parish'**
  String get stMarySParish;

  /// No description provided for @downloadPdfReceipt.
  ///
  /// In en, this message translates to:
  /// **'Download PDF Receipt'**
  String get downloadPdfReceipt;

  /// No description provided for @shareViaWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Share via WhatsApp'**
  String get shareViaWhatsapp;

  /// No description provided for @shareAnIntentionWithTheParishPrayerCommunityOrKeepItConfidenti.
  ///
  /// In en, this message translates to:
  /// **'Share an intention with the parish prayer community or keep it confidential.'**
  String get shareAnIntentionWithTheParishPrayerCommunityOrKeepItConfidenti;

  /// No description provided for @prayerRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer request title'**
  String get prayerRequestTitle;

  /// No description provided for @shortTitle.
  ///
  /// In en, this message translates to:
  /// **'Short title'**
  String get shortTitle;

  /// No description provided for @describeYourRequest.
  ///
  /// In en, this message translates to:
  /// **'Describe your request'**
  String get describeYourRequest;

  /// No description provided for @writeYourPrayerIntention.
  ///
  /// In en, this message translates to:
  /// **'Write your prayer intention...'**
  String get writeYourPrayerIntention;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get public;

  /// No description provided for @privateConfidential.
  ///
  /// In en, this message translates to:
  /// **'Private / Confidential'**
  String get privateConfidential;

  /// No description provided for @privateRequestsAreVisibleStrictlyToTheVicarPastor.
  ///
  /// In en, this message translates to:
  /// **'Private requests are visible strictly to the Vicar / Pastor.'**
  String get privateRequestsAreVisibleStrictlyToTheVicarPastor;

  /// No description provided for @submitPrayerRequest.
  ///
  /// In en, this message translates to:
  /// **'Submit Prayer Request'**
  String get submitPrayerRequest;

  /// No description provided for @recentRequests.
  ///
  /// In en, this message translates to:
  /// **'Recent requests'**
  String get recentRequests;

  /// No description provided for @forFamilyHealth.
  ///
  /// In en, this message translates to:
  /// **'For family health'**
  String get forFamilyHealth;

  /// No description provided for @submitted02Dec2026.
  ///
  /// In en, this message translates to:
  /// **'Submitted · 02 Dec 2026'**
  String get submitted02Dec2026;

  /// No description provided for @viewQr.
  ///
  /// In en, this message translates to:
  /// **'View QR'**
  String get viewQr;

  /// No description provided for @membershipQr.
  ///
  /// In en, this message translates to:
  /// **'Membership QR'**
  String get membershipQr;

  /// No description provided for @showThisQrCodeForMembershipVerification.
  ///
  /// In en, this message translates to:
  /// **'Show this QR code for membership verification'**
  String get showThisQrCodeForMembershipVerification;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformation;

  /// No description provided for @manageYourPersonalDetails.
  ///
  /// In en, this message translates to:
  /// **'Manage your personal details'**
  String get manageYourPersonalDetails;

  /// No description provided for @familyDetails.
  ///
  /// In en, this message translates to:
  /// **'Family Details'**
  String get familyDetails;

  /// No description provided for @viewYourFamilyMembers.
  ///
  /// In en, this message translates to:
  /// **'View your family members'**
  String get viewYourFamilyMembers;

  /// No description provided for @surveysElections.
  ///
  /// In en, this message translates to:
  /// **'Surveys & elections'**
  String get surveysElections;

  /// No description provided for @viewRecentSurveysAndElections.
  ///
  /// In en, this message translates to:
  /// **'View recent surveys and elections'**
  String get viewRecentSurveysAndElections;

  /// No description provided for @sacramentalRecords.
  ///
  /// In en, this message translates to:
  /// **'Sacramental Records'**
  String get sacramentalRecords;

  /// No description provided for @viewYourSacramentalRecords.
  ///
  /// In en, this message translates to:
  /// **'View your sacramental records'**
  String get viewYourSacramentalRecords;

  /// No description provided for @requestACertificate.
  ///
  /// In en, this message translates to:
  /// **'Request a certificate'**
  String get requestACertificate;

  /// No description provided for @checkThePastorSAvailability.
  ///
  /// In en, this message translates to:
  /// **'Check the pastor\'s availability'**
  String get checkThePastorSAvailability;

  /// No description provided for @familyVault.
  ///
  /// In en, this message translates to:
  /// **'Family Vault'**
  String get familyVault;

  /// No description provided for @checkCemeteryFamilyVaultService.
  ///
  /// In en, this message translates to:
  /// **'Check cemetery family vault service'**
  String get checkCemeteryFamilyVaultService;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @manageNotificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'Manage notification preferences'**
  String get manageNotificationPreferences;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @languageAndAppPreferences.
  ///
  /// In en, this message translates to:
  /// **'Language and app preferences'**
  String get languageAndAppPreferences;

  /// No description provided for @dailyPrayers.
  ///
  /// In en, this message translates to:
  /// **'Daily Prayers'**
  String get dailyPrayers;

  /// No description provided for @audioPrayersSermons.
  ///
  /// In en, this message translates to:
  /// **'Audio prayers & sermons'**
  String get audioPrayersSermons;

  /// No description provided for @collection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// No description provided for @rosary.
  ///
  /// In en, this message translates to:
  /// **'Rosary'**
  String get rosary;

  /// No description provided for @novena.
  ///
  /// In en, this message translates to:
  /// **'Novena'**
  String get novena;

  /// No description provided for @sermons.
  ///
  /// In en, this message translates to:
  /// **'Sermons'**
  String get sermons;

  /// No description provided for @morningPrayer.
  ///
  /// In en, this message translates to:
  /// **'Morning Prayer'**
  String get morningPrayer;

  /// No description provided for @holyRosary.
  ///
  /// In en, this message translates to:
  /// **'Holy Rosary'**
  String get holyRosary;

  /// No description provided for @stMarySNovena.
  ///
  /// In en, this message translates to:
  /// **'St. Mary’s Novena'**
  String get stMarySNovena;

  /// No description provided for @sundaySermon.
  ///
  /// In en, this message translates to:
  /// **'Sunday Sermon'**
  String get sundaySermon;

  /// No description provided for @audioDuration.
  ///
  /// In en, this message translates to:
  /// **'{duration} · Audio'**
  String audioDuration(String duration);

  /// No description provided for @sundayQurbana.
  ///
  /// In en, this message translates to:
  /// **'Sunday Qurbana'**
  String get sundayQurbana;

  /// No description provided for @sundayServiceVideo.
  ///
  /// In en, this message translates to:
  /// **'Sunday Service · Video'**
  String get sundayServiceVideo;

  /// No description provided for @sundayService.
  ///
  /// In en, this message translates to:
  /// **'Sunday Service'**
  String get sundayService;

  /// No description provided for @retreatTalk.
  ///
  /// In en, this message translates to:
  /// **'Retreat Talk'**
  String get retreatTalk;

  /// No description provided for @spiritualFormationVideo.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Formation · Video'**
  String get spiritualFormationVideo;

  /// No description provided for @spiritualFormation.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Formation'**
  String get spiritualFormation;

  /// No description provided for @parishSermon.
  ///
  /// In en, this message translates to:
  /// **'Parish Sermon'**
  String get parishSermon;

  /// No description provided for @faithFormation.
  ///
  /// In en, this message translates to:
  /// **'Faith Formation'**
  String get faithFormation;

  /// No description provided for @baptism.
  ///
  /// In en, this message translates to:
  /// **'Baptism'**
  String get baptism;

  /// No description provided for @label12Mar2002.
  ///
  /// In en, this message translates to:
  /// **'12 Mar 2002'**
  String get label12Mar2002;

  /// No description provided for @register102.
  ///
  /// In en, this message translates to:
  /// **'Register 102'**
  String get register102;

  /// No description provided for @firstHolyCommunion.
  ///
  /// In en, this message translates to:
  /// **'First Holy Communion'**
  String get firstHolyCommunion;

  /// No description provided for @label18Apr2010.
  ///
  /// In en, this message translates to:
  /// **'18 Apr 2010'**
  String get label18Apr2010;

  /// No description provided for @register48.
  ///
  /// In en, this message translates to:
  /// **'Register 48'**
  String get register48;

  /// No description provided for @confirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirmation'**
  String get confirmation;

  /// No description provided for @label22Nov2015.
  ///
  /// In en, this message translates to:
  /// **'22 Nov 2015'**
  String get label22Nov2015;

  /// No description provided for @register77.
  ///
  /// In en, this message translates to:
  /// **'Register 77'**
  String get register77;

  /// No description provided for @marriage.
  ///
  /// In en, this message translates to:
  /// **'Marriage'**
  String get marriage;

  /// No description provided for @notAvailableNoRecordLinked.
  ///
  /// In en, this message translates to:
  /// **'Not available · No record linked'**
  String get notAvailableNoRecordLinked;

  /// No description provided for @sacramentalRecords2.
  ///
  /// In en, this message translates to:
  /// **'Sacramental records'**
  String get sacramentalRecords2;

  /// No description provided for @verifiedRecordsAreReadOnlyInTheMobileApp.
  ///
  /// In en, this message translates to:
  /// **'Verified records are read-only in the mobile app.'**
  String get verifiedRecordsAreReadOnlyInTheMobileApp;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @allPastoralEnquiries.
  ///
  /// In en, this message translates to:
  /// **'All pastoral enquiries'**
  String get allPastoralEnquiries;

  /// No description provided for @submittedPastoralRequests.
  ///
  /// In en, this message translates to:
  /// **'Submitted pastoral requests'**
  String get submittedPastoralRequests;

  /// No description provided for @confirmed05Dec2026.
  ///
  /// In en, this message translates to:
  /// **'Confirmed · 05 Dec 2026'**
  String get confirmed05Dec2026;

  /// No description provided for @openSelectedEnquiry.
  ///
  /// In en, this message translates to:
  /// **'Open selected enquiry'**
  String get openSelectedEnquiry;

  /// No description provided for @contactAddressUpdate.
  ///
  /// In en, this message translates to:
  /// **'Contact / address update'**
  String get contactAddressUpdate;

  /// No description provided for @updateProfileDetails.
  ///
  /// In en, this message translates to:
  /// **'Update profile details'**
  String get updateProfileDetails;

  /// No description provided for @criticalChangesSuchAsNameDateOfBirthAndSacramentalDatesRequire.
  ///
  /// In en, this message translates to:
  /// **'Critical changes such as name, date of birth and sacramental dates require office approval.'**
  String get criticalChangesSuchAsNameDateOfBirthAndSacramentalDatesRequire;

  /// No description provided for @newMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'New mobile number'**
  String get newMobileNumber;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @newEmail.
  ///
  /// In en, this message translates to:
  /// **'New email'**
  String get newEmail;

  /// No description provided for @enterAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter address'**
  String get enterAddress;

  /// No description provided for @profilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get profilePhoto;

  /// No description provided for @uploadANewProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload a new profile photo'**
  String get uploadANewProfilePhoto;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @changeType.
  ///
  /// In en, this message translates to:
  /// **'Change type'**
  String get changeType;

  /// No description provided for @nameChange.
  ///
  /// In en, this message translates to:
  /// **'Name change'**
  String get nameChange;

  /// No description provided for @dateOfBirthUpdate.
  ///
  /// In en, this message translates to:
  /// **'Date of birth update'**
  String get dateOfBirthUpdate;

  /// No description provided for @sacramentalDateUpdate.
  ///
  /// In en, this message translates to:
  /// **'Sacramental date update'**
  String get sacramentalDateUpdate;

  /// No description provided for @submitUpdateRequest.
  ///
  /// In en, this message translates to:
  /// **'Submit Update Request'**
  String get submitUpdateRequest;

  /// No description provided for @allMembersInWard04.
  ///
  /// In en, this message translates to:
  /// **'All members in Ward 04'**
  String get allMembersInWard04;

  /// No description provided for @wardAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Ward Announcements'**
  String get wardAnnouncements;

  /// No description provided for @wardAnnouncements2.
  ///
  /// In en, this message translates to:
  /// **'Ward announcements'**
  String get wardAnnouncements2;

  /// No description provided for @noticesAreTargetedToMembersOfYourAssignedWard.
  ///
  /// In en, this message translates to:
  /// **'Notices are targeted to members of your assigned ward.'**
  String get noticesAreTargetedToMembersOfYourAssignedWard;

  /// No description provided for @announcementTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcement title'**
  String get announcementTitle;

  /// No description provided for @enterTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter title'**
  String get enterTitle;

  /// No description provided for @writeYourNotice.
  ///
  /// In en, this message translates to:
  /// **'Write your notice...'**
  String get writeYourNotice;

  /// No description provided for @audience.
  ///
  /// In en, this message translates to:
  /// **'Audience'**
  String get audience;

  /// No description provided for @wardCommitteeMembers.
  ///
  /// In en, this message translates to:
  /// **'Ward committee members'**
  String get wardCommitteeMembers;

  /// No description provided for @kudumbaUnitLeaders.
  ///
  /// In en, this message translates to:
  /// **'Kudumba unit leaders'**
  String get kudumbaUnitLeaders;

  /// No description provided for @sendWardNotice.
  ///
  /// In en, this message translates to:
  /// **'Send Ward Notice'**
  String get sendWardNotice;

  /// No description provided for @recentNotices.
  ///
  /// In en, this message translates to:
  /// **'Recent notices'**
  String get recentNotices;

  /// No description provided for @monthlyPrayerMeeting.
  ///
  /// In en, this message translates to:
  /// **'Monthly prayer meeting'**
  String get monthlyPrayerMeeting;

  /// No description provided for @sentToWard0401Dec2026.
  ///
  /// In en, this message translates to:
  /// **'Sent to Ward 04 · 01 Dec 2026'**
  String get sentToWard0401Dec2026;

  /// No description provided for @wardFamilyDirectory.
  ///
  /// In en, this message translates to:
  /// **'Ward Family Directory'**
  String get wardFamilyDirectory;

  /// No description provided for @assignedWardFamilies.
  ///
  /// In en, this message translates to:
  /// **'Assigned ward families'**
  String get assignedWardFamilies;

  /// No description provided for @directoryLimitedToWard04.
  ///
  /// In en, this message translates to:
  /// **'Directory limited to Ward 04.'**
  String get directoryLimitedToWard04;

  /// No description provided for @searchFamilies.
  ///
  /// In en, this message translates to:
  /// **'Search families'**
  String get searchFamilies;

  /// No description provided for @houseNameOrMemberName.
  ///
  /// In en, this message translates to:
  /// **'House name or member name'**
  String get houseNameOrMemberName;

  /// No description provided for @label4MembersActive.
  ///
  /// In en, this message translates to:
  /// **'4 members · Active'**
  String get label4MembersActive;

  /// No description provided for @label3MembersActive.
  ///
  /// In en, this message translates to:
  /// **'3 members · Active'**
  String get label3MembersActive;

  /// No description provided for @label5MembersResidingAbroad.
  ///
  /// In en, this message translates to:
  /// **'5 members · Residing abroad'**
  String get label5MembersResidingAbroad;

  /// No description provided for @label2MembersActive.
  ///
  /// In en, this message translates to:
  /// **'2 members · Active'**
  String get label2MembersActive;

  /// No description provided for @familyVisitLog.
  ///
  /// In en, this message translates to:
  /// **'Family Visit Log'**
  String get familyVisitLog;

  /// No description provided for @pastoralUnitVisitLog.
  ///
  /// In en, this message translates to:
  /// **'Pastoral / unit visit log'**
  String get pastoralUnitVisitLog;

  /// No description provided for @familyHouseName.
  ///
  /// In en, this message translates to:
  /// **'Family / house name'**
  String get familyHouseName;

  /// No description provided for @selectOrSearchFamily.
  ///
  /// In en, this message translates to:
  /// **'Select or search family'**
  String get selectOrSearchFamily;

  /// No description provided for @visitDate.
  ///
  /// In en, this message translates to:
  /// **'Visit date'**
  String get visitDate;

  /// No description provided for @visitNotes.
  ///
  /// In en, this message translates to:
  /// **'Visit notes'**
  String get visitNotes;

  /// No description provided for @recordVisitDetails.
  ///
  /// In en, this message translates to:
  /// **'Record visit details'**
  String get recordVisitDetails;

  /// No description provided for @flagForSpecialSupport.
  ///
  /// In en, this message translates to:
  /// **'Flag for special support'**
  String get flagForSpecialSupport;

  /// No description provided for @flaggedFamiliesCanBeBroughtToTheAttentionOfTheParishOffice.
  ///
  /// In en, this message translates to:
  /// **'Flagged families can be brought to the attention of the parish office.'**
  String get flaggedFamiliesCanBeBroughtToTheAttentionOfTheParishOffice;

  /// No description provided for @saveVisitRecord.
  ///
  /// In en, this message translates to:
  /// **'Save Visit Record'**
  String get saveVisitRecord;

  /// No description provided for @recentVisits.
  ///
  /// In en, this message translates to:
  /// **'Recent visits'**
  String get recentVisits;

  /// No description provided for @visited02Dec2026.
  ///
  /// In en, this message translates to:
  /// **'Visited · 02 Dec 2026'**
  String get visited02Dec2026;

  /// No description provided for @logged.
  ///
  /// In en, this message translates to:
  /// **'Logged'**
  String get logged;

  /// No description provided for @wardTools.
  ///
  /// In en, this message translates to:
  /// **'Ward tools'**
  String get wardTools;

  /// No description provided for @wardDashboard.
  ///
  /// In en, this message translates to:
  /// **'Ward Dashboard'**
  String get wardDashboard;

  /// No description provided for @wardLeader.
  ///
  /// In en, this message translates to:
  /// **'WARD LEADER'**
  String get wardLeader;

  /// No description provided for @ward04KudumbaUnit.
  ///
  /// In en, this message translates to:
  /// **'Ward 04 · Kudumba Unit'**
  String get ward04KudumbaUnit;

  /// No description provided for @coordinateYourAssignedFamiliesAndPrayerUnitActivities.
  ///
  /// In en, this message translates to:
  /// **'Coordinate your assigned families and prayer unit activities.'**
  String get coordinateYourAssignedFamiliesAndPrayerUnitActivities;

  /// No description provided for @assignedFamilies.
  ///
  /// In en, this message translates to:
  /// **'Assigned families'**
  String get assignedFamilies;

  /// No description provided for @meetingAttendance.
  ///
  /// In en, this message translates to:
  /// **'Meeting attendance'**
  String get meetingAttendance;

  /// No description provided for @visitsLogged.
  ///
  /// In en, this message translates to:
  /// **'Visits logged'**
  String get visitsLogged;

  /// No description provided for @collectionsLogged.
  ///
  /// In en, this message translates to:
  /// **'Collections logged'**
  String get collectionsLogged;

  /// No description provided for @assignedHouseholds.
  ///
  /// In en, this message translates to:
  /// **'Assigned households'**
  String get assignedHouseholds;

  /// No description provided for @prayerMeetingAttendance.
  ///
  /// In en, this message translates to:
  /// **'Prayer Meeting Attendance'**
  String get prayerMeetingAttendance;

  /// No description provided for @markAttendance.
  ///
  /// In en, this message translates to:
  /// **'Mark attendance'**
  String get markAttendance;

  /// No description provided for @recordHouseVisits.
  ///
  /// In en, this message translates to:
  /// **'Record house visits'**
  String get recordHouseVisits;

  /// No description provided for @sendWardNotices.
  ///
  /// In en, this message translates to:
  /// **'Send ward notices'**
  String get sendWardNotices;

  /// No description provided for @offlineCollectionLog.
  ///
  /// In en, this message translates to:
  /// **'Offline Collection Log'**
  String get offlineCollectionLog;

  /// No description provided for @cashReceivedAtMeetings.
  ///
  /// In en, this message translates to:
  /// **'Cash received at meetings'**
  String get cashReceivedAtMeetings;

  /// No description provided for @monthlyFamilySubscription.
  ///
  /// In en, this message translates to:
  /// **'Monthly family subscription'**
  String get monthlyFamilySubscription;

  /// No description provided for @cashCollectionLog.
  ///
  /// In en, this message translates to:
  /// **'Cash collection log'**
  String get cashCollectionLog;

  /// No description provided for @recordOfflineCashSubscriptionsReceivedDuringUnitMeetingsForOff.
  ///
  /// In en, this message translates to:
  /// **'Record offline cash subscriptions received during unit meetings for office reconciliation.'**
  String get recordOfflineCashSubscriptionsReceivedDuringUnitMeetingsForOff;

  /// No description provided for @collectedFrom.
  ///
  /// In en, this message translates to:
  /// **'Collected from'**
  String get collectedFrom;

  /// No description provided for @familyMemberName.
  ///
  /// In en, this message translates to:
  /// **'Family / member name'**
  String get familyMemberName;

  /// No description provided for @collectionType.
  ///
  /// In en, this message translates to:
  /// **'Collection type'**
  String get collectionType;

  /// No description provided for @annualFamilySubscription.
  ///
  /// In en, this message translates to:
  /// **'Annual family subscription'**
  String get annualFamilySubscription;

  /// No description provided for @specialOffering.
  ///
  /// In en, this message translates to:
  /// **'Special offering'**
  String get specialOffering;

  /// No description provided for @amountReceived.
  ///
  /// In en, this message translates to:
  /// **'Amount received'**
  String get amountReceived;

  /// No description provided for @amountInInr.
  ///
  /// In en, this message translates to:
  /// **'Amount in INR'**
  String get amountInInr;

  /// No description provided for @collectionDate.
  ///
  /// In en, this message translates to:
  /// **'Collection date'**
  String get collectionDate;

  /// No description provided for @referenceNotes.
  ///
  /// In en, this message translates to:
  /// **'Reference / notes'**
  String get referenceNotes;

  /// No description provided for @optionalReference.
  ///
  /// In en, this message translates to:
  /// **'Optional reference'**
  String get optionalReference;

  /// No description provided for @saveCollectionEntry.
  ///
  /// In en, this message translates to:
  /// **'Save Collection Entry'**
  String get saveCollectionEntry;

  /// No description provided for @recentEntries.
  ///
  /// In en, this message translates to:
  /// **'Recent entries'**
  String get recentEntries;

  /// No description provided for @monthlySubscription80002Dec2026.
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription · ₹800 · 02 Dec 2026'**
  String get monthlySubscription80002Dec2026;

  /// No description provided for @family.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get family;

  /// No description provided for @member.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get member;

  /// No description provided for @qrScan.
  ///
  /// In en, this message translates to:
  /// **'QR Scan'**
  String get qrScan;

  /// No description provided for @monthlyKudumbaKoottayimaMarkFamilyWiseOrMemberWiseAttendance.
  ///
  /// In en, this message translates to:
  /// **'Monthly Kudumba Koottayima · Mark family-wise or member-wise attendance.'**
  String get monthlyKudumbaKoottayimaMarkFamilyWiseOrMemberWiseAttendance;

  /// No description provided for @meetingDate.
  ///
  /// In en, this message translates to:
  /// **'Meeting date'**
  String get meetingDate;

  /// No description provided for @label4Members.
  ///
  /// In en, this message translates to:
  /// **'4 members'**
  String get label4Members;

  /// No description provided for @label3Members.
  ///
  /// In en, this message translates to:
  /// **'3 members'**
  String get label3Members;

  /// No description provided for @label5Members.
  ///
  /// In en, this message translates to:
  /// **'5 members'**
  String get label5Members;

  /// No description provided for @label2Members.
  ///
  /// In en, this message translates to:
  /// **'2 members'**
  String get label2Members;

  /// No description provided for @saveAttendance.
  ///
  /// In en, this message translates to:
  /// **'Save Attendance'**
  String get saveAttendance;

  /// No description provided for @recentCashCollections.
  ///
  /// In en, this message translates to:
  /// **'Recent Cash Collections'**
  String get recentCashCollections;

  /// No description provided for @recentCashCollections2.
  ///
  /// In en, this message translates to:
  /// **'Recent cash collections'**
  String get recentCashCollections2;

  /// No description provided for @monthlySubscription80028Nov2026.
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription · ₹800 · 28 Nov 2026'**
  String get monthlySubscription80028Nov2026;

  /// No description provided for @specialOffering150021Nov2026.
  ///
  /// In en, this message translates to:
  /// **'Special offering · ₹1,500 · 21 Nov 2026'**
  String get specialOffering150021Nov2026;

  /// No description provided for @recentVisits2.
  ///
  /// In en, this message translates to:
  /// **'Recent Visits'**
  String get recentVisits2;

  /// No description provided for @visited28Nov2026.
  ///
  /// In en, this message translates to:
  /// **'Visited · 28 Nov 2026'**
  String get visited28Nov2026;

  /// No description provided for @visited21Nov2026.
  ///
  /// In en, this message translates to:
  /// **'Visited · 21 Nov 2026'**
  String get visited21Nov2026;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlaying;

  /// No description provided for @sundayReflection.
  ///
  /// In en, this message translates to:
  /// **'Sunday Reflection'**
  String get sundayReflection;

  /// No description provided for @frThomasSpiritualMessage.
  ///
  /// In en, this message translates to:
  /// **'Fr. Thomas • Spiritual Message'**
  String get frThomasSpiritualMessage;

  /// No description provided for @memberIdOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Member ID / Email'**
  String get memberIdOrEmail;

  /// No description provided for @shortSunday.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get shortSunday;

  /// No description provided for @shortMonday.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get shortMonday;

  /// No description provided for @shortTuesday.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get shortTuesday;

  /// No description provided for @shortWednesday.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get shortWednesday;

  /// No description provided for @shortThursday.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get shortThursday;

  /// No description provided for @shortFriday.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get shortFriday;

  /// No description provided for @shortSaturday.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get shortSaturday;

  /// No description provided for @upiApps.
  ///
  /// In en, this message translates to:
  /// **'UPI · Google Pay / PhonePe / Paytm / BHIM'**
  String get upiApps;

  /// No description provided for @emergencyAndObituary.
  ///
  /// In en, this message translates to:
  /// **'Emergency & Obituary'**
  String get emergencyAndObituary;

  /// No description provided for @obituaryNoticeFromParish.
  ///
  /// In en, this message translates to:
  /// **'Obituary notice from the parish'**
  String get obituaryNoticeFromParish;

  /// No description provided for @timeAtVenue.
  ///
  /// In en, this message translates to:
  /// **'{time} · {venue}'**
  String timeAtVenue(String time, String venue);

  /// No description provided for @dayAtTime.
  ///
  /// In en, this message translates to:
  /// **'{day} · {time}'**
  String dayAtTime(String day, String time);

  /// No description provided for @memberIdWithValue.
  ///
  /// In en, this message translates to:
  /// **'Member ID: {id}'**
  String memberIdWithValue(String id);

  /// No description provided for @officialParishReceipt.
  ///
  /// In en, this message translates to:
  /// **'Official parish receipt · Receipt #{receiptNumber}'**
  String officialParishReceipt(String receiptNumber);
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
