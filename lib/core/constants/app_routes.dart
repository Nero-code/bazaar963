// --- Route Names ---
abstract class AppRoutes {
  static const domain = String.fromEnvironment('DOM');
  static const splash = '/';
  static const home = '/ads';
  // static const adDetails = '/ads/:id';
  static String adDetailsPath(String id) => '/ads/$id';
  static const myAds = '/my-ads';
  static String editMyAds({String id = '0'}) => '/my-ads/$id';

  static const account = '/account';
  static const auth = '/auth';
  static String authQueryParams(Map<String, String> params) =>
      '/auth?${params.entries.map((e) => "${e.key}=${e.value}").join('&')}';
  static const profile = 'profile';

  static const favs = '/favs';
  static const search = '/search';

  static const packages = '/packages';

  static const telegram = String.fromEnvironment('TELEGRAM');
}
