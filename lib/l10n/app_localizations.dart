import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @myAds.
  ///
  /// In en, this message translates to:
  /// **'My Ads'**
  String get myAds;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @mainPhoto.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get mainPhoto;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @boost.
  ///
  /// In en, this message translates to:
  /// **'Boost'**
  String get boost;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @posts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get posts;

  /// No description provided for @stars.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get stars;

  /// No description provided for @expirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expires At'**
  String get expirationDate;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @buyMore.
  ///
  /// In en, this message translates to:
  /// **'Buy More'**
  String get buyMore;

  /// No description provided for @noPackAvailable.
  ///
  /// In en, this message translates to:
  /// **'No packages active buy now'**
  String get noPackAvailable;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @phoneNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get phoneNumberIsRequired;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @profileNotSet.
  ///
  /// In en, this message translates to:
  /// **'Please add your profile information'**
  String get profileNotSet;

  /// No description provided for @searchResult.
  ///
  /// In en, this message translates to:
  /// **'Search Result'**
  String get searchResult;

  /// No description provided for @detailsOfSearchResult.
  ///
  /// In en, this message translates to:
  /// **'Details of the search result'**
  String get detailsOfSearchResult;

  /// No description provided for @imagesRequired.
  ///
  /// In en, this message translates to:
  /// **'At least one is is needed'**
  String get imagesRequired;

  /// No description provided for @cannotEditRequest.
  ///
  /// In en, this message translates to:
  /// **'Request closed cannot edit '**
  String get cannotEditRequest;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategory;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @selectCity.
  ///
  /// In en, this message translates to:
  /// **'Select City'**
  String get selectCity;

  /// No description provided for @manufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get manufacturer;

  /// No description provided for @selectModel.
  ///
  /// In en, this message translates to:
  /// **'Select Model'**
  String get selectModel;

  /// No description provided for @used.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get used;

  /// No description provided for @fuelType.
  ///
  /// In en, this message translates to:
  /// **'Fuel Type'**
  String get fuelType;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @invalidPrice.
  ///
  /// In en, this message translates to:
  /// **'Invalid Price'**
  String get invalidPrice;

  /// No description provided for @startPrice.
  ///
  /// In en, this message translates to:
  /// **'Start Price'**
  String get startPrice;

  /// No description provided for @endPrice.
  ///
  /// In en, this message translates to:
  /// **'End Price'**
  String get endPrice;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get priceRange;

  /// No description provided for @availability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get availability;

  /// No description provided for @usedKilometers.
  ///
  /// In en, this message translates to:
  /// **'Used Kilometers (max)'**
  String get usedKilometers;

  /// No description provided for @isModified.
  ///
  /// In en, this message translates to:
  /// **'Is Modified'**
  String get isModified;

  /// No description provided for @modificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Modification Description'**
  String get modificationDescription;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @isRegistered.
  ///
  /// In en, this message translates to:
  /// **'Is Registered'**
  String get isRegistered;

  /// No description provided for @carSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Car Specifications'**
  String get carSpecifications;

  /// No description provided for @transmission.
  ///
  /// In en, this message translates to:
  /// **'Transmission'**
  String get transmission;

  /// No description provided for @registrationType.
  ///
  /// In en, this message translates to:
  /// **'Registration Type'**
  String get registrationType;

  /// No description provided for @carBodyType.
  ///
  /// In en, this message translates to:
  /// **'Car Body Type'**
  String get carBodyType;

  /// No description provided for @driveSystem.
  ///
  /// In en, this message translates to:
  /// **'Drive System'**
  String get driveSystem;

  /// No description provided for @seatsCount.
  ///
  /// In en, this message translates to:
  /// **'Seats Count'**
  String get seatsCount;

  /// No description provided for @doorsCount.
  ///
  /// In en, this message translates to:
  /// **'Doors Count'**
  String get doorsCount;

  /// No description provided for @usageType.
  ///
  /// In en, this message translates to:
  /// **'Usage Type'**
  String get usageType;

  /// No description provided for @motorcycleSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle Specifications'**
  String get motorcycleSpecifications;

  /// No description provided for @suspension.
  ///
  /// In en, this message translates to:
  /// **'Suspension'**
  String get suspension;

  /// No description provided for @motorBodyType.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle Body Type'**
  String get motorBodyType;

  /// No description provided for @motorTransmission.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle Transmission'**
  String get motorTransmission;

  /// No description provided for @truckSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Truck Specifications'**
  String get truckSpecifications;

  /// No description provided for @truckBodyType.
  ///
  /// In en, this message translates to:
  /// **'Truck BodyType'**
  String get truckBodyType;

  /// No description provided for @sellerType.
  ///
  /// In en, this message translates to:
  /// **'ٍSeller Type'**
  String get sellerType;

  /// No description provided for @axisCount.
  ///
  /// In en, this message translates to:
  /// **'Axis Count'**
  String get axisCount;

  /// No description provided for @backstorageLength.
  ///
  /// In en, this message translates to:
  /// **'Backstorage Length'**
  String get backstorageLength;

  /// No description provided for @backstorageHeight.
  ///
  /// In en, this message translates to:
  /// **'Backstorage Height'**
  String get backstorageHeight;

  /// No description provided for @trucksUsageType.
  ///
  /// In en, this message translates to:
  /// **'Trucks Usage Type'**
  String get trucksUsageType;

  /// No description provided for @contactSeller.
  ///
  /// In en, this message translates to:
  /// **'Contact Seller'**
  String get contactSeller;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @manufactureYear.
  ///
  /// In en, this message translates to:
  /// **'Manufacture Year'**
  String get manufactureYear;

  /// No description provided for @condition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get condition;

  /// No description provided for @newStatus.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newStatus;

  /// No description provided for @installment.
  ///
  /// In en, this message translates to:
  /// **'Installment'**
  String get installment;

  /// No description provided for @rentDuration.
  ///
  /// In en, this message translates to:
  /// **'Rent Duration'**
  String get rentDuration;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @addAd.
  ///
  /// In en, this message translates to:
  /// **'Post an Ad'**
  String get addAd;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{{count} minute ago} other{{count} minutes ago}}'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{{count} hour ago} other{{count} hours ago}}'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{{count} day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @weeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{{count} week ago} other{{count} weeks ago}}'**
  String weeksAgo(int count);

  /// No description provided for @monthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{{count} month ago} other{{count} months ago}}'**
  String monthsAgo(int count);

  /// No description provided for @yearsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count,plural, =1{{count} year ago} other{{count} years ago}}'**
  String yearsAgo(int count);

  /// No description provided for @publishNewAd.
  ///
  /// In en, this message translates to:
  /// **'Publish New Ad'**
  String get publishNewAd;

  /// No description provided for @editAd.
  ///
  /// In en, this message translates to:
  /// **'Edit Ad'**
  String get editAd;

  /// No description provided for @favs.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favs;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @loginBtn.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginBtn;

  /// No description provided for @loginToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Login to unlock full app experience!'**
  String get loginToUnlock;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get uploading;

  /// No description provided for @modified.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get modified;

  /// No description provided for @notModified.
  ///
  /// In en, this message translates to:
  /// **'Not Modified'**
  String get notModified;

  /// No description provided for @notSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not Specified'**
  String get notSpecified;

  /// No description provided for @noAdsFound.
  ///
  /// In en, this message translates to:
  /// **'No ads found'**
  String get noAdsFound;

  /// No description provided for @noPackages.
  ///
  /// In en, this message translates to:
  /// **'No packages available!'**
  String get noPackages;

  /// No description provided for @errorProfileUpdate.
  ///
  /// In en, this message translates to:
  /// **'Error! could not update profile'**
  String get errorProfileUpdate;

  /// No description provided for @nameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameIsRequired;

  /// No description provided for @birthDateIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Birth date is required'**
  String get birthDateIsRequired;

  /// No description provided for @noMoreContent.
  ///
  /// In en, this message translates to:
  /// **'No more content'**
  String get noMoreContent;

  /// No description provided for @emptyList.
  ///
  /// In en, this message translates to:
  /// **'No content'**
  String get emptyList;

  /// No description provided for @emptyStatus.
  ///
  /// In en, this message translates to:
  /// **'Status updates will be shown here...'**
  String get emptyStatus;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternetConnection;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error'**
  String get serverError;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error'**
  String get unexpectedError;

  /// No description provided for @logoutQuestion.
  ///
  /// In en, this message translates to:
  /// **'Logout?'**
  String get logoutQuestion;

  /// No description provided for @areYouSureYouWantToLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areYouSureYouWantToLogout;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @buyMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you want to top up your balance?'**
  String get buyMoreTitle;

  /// No description provided for @buyMoreBody.
  ///
  /// In en, this message translates to:
  /// **'You will be sent to customer service via Telegram to complete the process'**
  String get buyMoreBody;

  /// No description provided for @splashTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Your Car And Sell it easily'**
  String get splashTitle;

  /// No description provided for @splashContent.
  ///
  /// In en, this message translates to:
  /// **'Experience top-quality cars with a seamless booking process and exceptional service. Your perfect car is just a drive away'**
  String get splashContent;

  /// No description provided for @adBoosted.
  ///
  /// In en, this message translates to:
  /// **'Ad Boosted Successfully'**
  String get adBoosted;

  /// No description provided for @adBoostedDescription.
  ///
  /// In en, this message translates to:
  /// **'Your ad has been boosted and will now appear at the top of the search results.'**
  String get adBoostedDescription;

  /// No description provided for @adChangesSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes Saved'**
  String get adChangesSaved;

  /// No description provided for @adChangesSavedContent.
  ///
  /// In en, this message translates to:
  /// **'Your ad changes have been saved successfully.'**
  String get adChangesSavedContent;

  /// No description provided for @requestClosed.
  ///
  /// In en, this message translates to:
  /// **'Request closed'**
  String get requestClosed;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
