abstract class ApiRoutes {
  static const domain = String.fromEnvironment('API_URL', defaultValue: 'bazaar963.com');

  //  AUTH
  static const requestOtp = "$domain/";
  static const verifyOtp = "$domain/";
  static const refreshToken = "$domain/";

  //  PROFILE
  static const profile = "$domain/";

  //  PACKAGES
  static const packages = "$domain/";

  //  ADS
  static const ads = "$domain/";
  static const like = "$domain/";
  static const share = "$domain/";
}
