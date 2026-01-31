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
}
