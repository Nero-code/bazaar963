abstract class ApiRoutes {
  static const domain = String.fromEnvironment('API', defaultValue: 'bazaar963.com');

  //  AUTH
  static const requestOtp = '$domain/Authentication/RequestOtp';
  static const verifyOtp = '$domain/Authentication/VerifyOtp';
  static const refreshToken = '$domain/Authentication/VerifyOtp';

  //  PROFILE
  static const profile = '$domain/Profile';
  static String profileEdit(String id) => '$domain/Profile/$id';

  //  PACKAGES
  static const packages = '$domain/Packages';

  //  ADS
  static const ads = '$domain/Ads/home';
  static String adDetails(String id) => '$domain/Ads/home/$id';
  static const like = '$domain/Ads/like';
  static const search = '$domain/Ads/search';

  /// `Post / Get: $domain/MyAds`
  ///
  /// `Get / Put / Delete: $domain/MyAds/{id}`
  static const myAds = '$domain/MyAds';
  static String myAdDetails(String id) => '$domain/MyAds/$id';

  static const favorites = '$domain/favorites';

  /// Use `extras` (Masters) to get both **cities** and **manufacturers** in a single request.
  static const extras = '$domain/Masters', cities = '$domain/Cities', manufacturers = '$domain/Manufacturers';

  /// `vehicleModels` is a route for specific data regarding the models, like:
  ///   * model Name.
  ///   * manufacturer Name.
  ///   * category
  static const vehicleModels = '$domain/VehicleModels';
}
