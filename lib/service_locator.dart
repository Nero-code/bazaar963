import 'package:bazaar963/app/data/repos/ads/ads_repo.dart';
import 'package:bazaar963/app/data/sources/remote/ads_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/ads/ads_contract.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/app/services/single_token_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> init() async {
  sl.registerLazySingleton(() => FlutterSecureStorage());

  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);

  final logger = Logger();
  sl.registerLazySingleton(() => logger);

  sl.registerLazySingleton(
    () => NetworkInfo(internetConnection: InternetConnection.createInstance()),
    dispose: (ni) => ni.dispose(),
  );
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => SingleTokenService(storage: sl(), client: sl(), logger: sl()));
  sl.registerLazySingleton(() => DioClientHelper(client: sl(), tokenService: sl(), logger: sl()));

  //  R E M O T E   S O U R C E S
  sl.registerFactory<AdsRemoteSource>(() => AdsRemoteSourceImpl(sl()));

  //  R E P O S I T O R I E S
  sl.registerLazySingleton<AdsContract>(() => AdsRepo(remoteSource: sl(), networkInfo: sl(), logger: sl()));

  //  U S E C A S E S
  sl.registerFactory(() => AdsUsecases(adsContract: sl()));
}
