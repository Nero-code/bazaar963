abstract class ApiRoutes {
  static const domain = String.fromEnvironment('API', defaultValue: 'bazaar963.com');

  //  AUTH
  static const requestOtp = "$domain/Authentication/RequestOtp";
  static const verifyOtp = "$domain/Authentication/VerifyOtp";
  static const refreshToken = "$domain/Authentication/VerifyOtp";

  //  PROFILE
  static const profile = "$domain/Profile";

  //  PACKAGES
  static const packages = "$domain/Packages";

  //  ADS
  static const ads = "$domain/Ads/home";
  static const like = "$domain/Ads/like";
  static const search = "$domain/Ads/search";

  /// `Post / Get: $domain/MyAds`
  ///
  /// `Get / Put / Delete: $domain/MyAds/{id}`
  static const myAds = "$domain/MyAds";

  static const cities = "$domain/Cities";
  static const manufacturers = "$domain/Manufacturers";
  static const vehicleModels = "$domain/VehicleModels";
}
