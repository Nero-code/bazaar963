abstract class ApiRoutes {
  static const domain = String.fromEnvironment('API', defaultValue: 'bazaar963.com');

  //  AUTH
  static const requestOtp = '$domain/api/Authentication/RequestOtp';
  static const verifyOtp = '$domain/api/Authentication/VerifyOtp';
  static const refreshToken = '$domain/api/Authentication/VerifyOtp';

  //  PROFILE
  static const profile = '$domain/api/Profile';
  static String profileEdit(String id) => '$domain/api/Profile/$id';

  //  PACKAGES
  static const packages = '$domain/api/Packages';
  static const myPackages = '$domain/api/Packages/my';

  //  ADS
  static const ads = '$domain/api/Ads/home';
  static String adDetails(String slug) => '$domain/api/Ads/ad/$slug';
  static const like = '$domain/api/Ads/like';
  static const search = '$domain/api/Ads/search';

  static const banners = '$domain/api/AdBanners';

  /// `Post / Get: $domain/api/MyAds`
  ///
  /// `Get / Put / Delete: $domain/api/MyAds/{id}`
  static const myAds = '$domain/api/MyAds';
  static const imageUpload = '$domain/api/MyAds/upload-image';
  static String myAdDetails(String id) => '$domain/api/MyAds/$id';

  static const favorites = '$domain/api/ads/favorites';

  /// Use `extras` (Masters) to get both **cities** and **manufacturers** in a single request.
  static const extras = '$domain/api/Masters',
      cities = '$domain/api/Cities',
      manufacturers = '$domain/api/Manufacturers';

  /// `vehicleModels` is a route for specific data regarding the models, like:
  ///   * model Name.
  ///   * manufacturer Name.
  ///   * category
  static const vehicleModels = '$domain/api/VehicleModels';

  static String boostAd(String id) => '$domain/api/MyAds/star-ad/$id';
}
