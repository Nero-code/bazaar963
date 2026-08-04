// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get myAds => 'My Ads';

  @override
  String get account => 'Account';

  @override
  String get name => 'Name';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get gender => 'Gender';

  @override
  String get mainPhoto => 'Main';

  @override
  String get ok => 'OK';

  @override
  String get boost => 'Boost';

  @override
  String get description => 'Description';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get call => 'Call';

  @override
  String get posts => 'Posts';

  @override
  String get stars => 'Stars';

  @override
  String get expirationDate => 'Expires At';

  @override
  String get buy => 'Buy';

  @override
  String get buyMore => 'Buy More';

  @override
  String get noPackAvailable => 'No packages active buy now';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneNumberIsRequired => 'Phone number is required';

  @override
  String get language => 'Language';

  @override
  String get save => 'Save';

  @override
  String get search => 'Search...';

  @override
  String get filters => 'Filters';

  @override
  String get reset => 'Reset';

  @override
  String get apply => 'Apply';

  @override
  String get profileNotSet => 'Please add your profile information';

  @override
  String get searchResult => 'Search Result';

  @override
  String get detailsOfSearchResult => 'Details of the search result';

  @override
  String get imagesRequired => 'At least one is is needed';

  @override
  String get cannotEditRequest => 'Request closed cannot edit ';

  @override
  String get category => 'Category';

  @override
  String get selectCategory => 'Select Category';

  @override
  String get city => 'City';

  @override
  String get selectCity => 'Select City';

  @override
  String get manufacturer => 'Manufacturer';

  @override
  String get selectModel => 'Select Model';

  @override
  String get used => 'Used';

  @override
  String get fuelType => 'Fuel Type';

  @override
  String get price => 'Price';

  @override
  String get invalidPrice => 'Invalid Price';

  @override
  String get startPrice => 'Start Price';

  @override
  String get endPrice => 'End Price';

  @override
  String get priceRange => 'Price Range';

  @override
  String get availability => 'Availability';

  @override
  String get usedKilometers => 'Used Kilometers (max)';

  @override
  String get isModified => 'Is Modified';

  @override
  String get modificationDescription => 'Modification Description';

  @override
  String get color => 'Color';

  @override
  String get isRegistered => 'Is Registered';

  @override
  String get carSpecifications => 'Car Specifications';

  @override
  String get transmission => 'Transmission';

  @override
  String get registrationType => 'Registration Type';

  @override
  String get carBodyType => 'Car Body Type';

  @override
  String get driveSystem => 'Drive System';

  @override
  String get seatsCount => 'Seats Count';

  @override
  String get doorsCount => 'Doors Count';

  @override
  String get usageType => 'Usage Type';

  @override
  String get motorcycleSpecifications => 'Motorcycle Specifications';

  @override
  String get suspension => 'Suspension';

  @override
  String get motorBodyType => 'Motorcycle Body Type';

  @override
  String get motorTransmission => 'Motorcycle Transmission';

  @override
  String get truckSpecifications => 'Truck Specifications';

  @override
  String get truckBodyType => 'Truck BodyType';

  @override
  String get sellerType => 'ٍSeller Type';

  @override
  String get axisCount => 'Axis Count';

  @override
  String get backstorageLength => 'Backstorage Length';

  @override
  String get backstorageHeight => 'Backstorage Height';

  @override
  String get trucksUsageType => 'Trucks Usage Type';

  @override
  String get contactSeller => 'Contact Seller';

  @override
  String get details => 'Details';

  @override
  String get manufactureYear => 'Manufacture Year';

  @override
  String get condition => 'Condition';

  @override
  String get newStatus => 'New';

  @override
  String get installment => 'Installment';

  @override
  String get rentDuration => 'Rent Duration';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get addAd => 'Post an Ad';

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '$count minute ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '$count hour ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '$count day ago',
    );
    return '$_temp0';
  }

  @override
  String weeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks ago',
      one: '$count week ago',
    );
    return '$_temp0';
  }

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months ago',
      one: '$count month ago',
    );
    return '$_temp0';
  }

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years ago',
      one: '$count year ago',
    );
    return '$_temp0';
  }

  @override
  String get publishNewAd => 'Publish New Ad';

  @override
  String get editAd => 'Edit Ad';

  @override
  String get favs => 'Favorites';

  @override
  String get login => 'Login';

  @override
  String get loginBtn => 'Login';

  @override
  String get loginToUnlock => 'Login to unlock full app experience!';

  @override
  String get uploading => 'Uploading';

  @override
  String get modified => 'Modified';

  @override
  String get notModified => 'Not Modified';

  @override
  String get notSpecified => 'Not Specified';

  @override
  String get noAdsFound => 'No ads found';

  @override
  String get noPackages => 'No packages available!';

  @override
  String get errorProfileUpdate => 'Error! could not update profile';

  @override
  String get nameIsRequired => 'Name is required';

  @override
  String get birthDateIsRequired => 'Birth date is required';

  @override
  String get noMoreContent => 'No more content';

  @override
  String get emptyList => 'No content';

  @override
  String get emptyStatus => 'Status updates will be shown here...';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get serverError => 'Server error';

  @override
  String get unexpectedError => 'Unexpected error';

  @override
  String get logoutQuestion => 'Logout?';

  @override
  String get areYouSureYouWantToLogout => 'Are you sure you want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get logout => 'Logout';

  @override
  String get buyMoreTitle => 'Do you want to top up your balance?';

  @override
  String get buyMoreBody =>
      'You will be sent to customer service via Telegram to complete the process';

  @override
  String get splashTitle => 'Add Your Car And Sell it easily';

  @override
  String get splashContent =>
      'Experience top-quality cars with a seamless booking process and exceptional service. Your perfect car is just a drive away';

  @override
  String get adBoosted => 'Ad Boosted Successfully';

  @override
  String get adBoostedDescription =>
      'Your ad has been boosted and will now appear at the top of the search results.';

  @override
  String get adChangesSaved => 'Changes Saved';

  @override
  String get adChangesSavedContent =>
      'Your ad changes have been saved successfully.';

  @override
  String get requestClosed => 'Request closed';
}
