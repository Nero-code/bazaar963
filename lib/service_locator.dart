import 'dart:io';

import 'package:bazaar963/app/data/repos/account_repo.dart';
import 'package:bazaar963/app/data/repos/ads_repo.dart';
import 'package:bazaar963/app/data/repos/auth_repo.dart';
import 'package:bazaar963/app/data/repos/publish_repo.dart';
import 'package:bazaar963/app/data/sources/local/account_local_source.dart';
import 'package:bazaar963/app/data/sources/remote/account_remote_source.dart';
import 'package:bazaar963/app/data/sources/remote/ads_remote_source.dart';
import 'package:bazaar963/app/data/sources/remote/auth_remote_source.dart';
import 'package:bazaar963/app/data/sources/remote/publish_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/account/account_contract.dart';
import 'package:bazaar963/app/domain/contracts/ads/ads_contract.dart';
import 'package:bazaar963/app/domain/contracts/auth/auth_contract.dart';
import 'package:bazaar963/app/domain/contracts/publish/publish_contract.dart';
import 'package:bazaar963/app/domain/usecases/account_usecases.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/app/domain/usecases/auth_usecases.dart';
import 'package:bazaar963/app/domain/usecases/publish_usecases.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/app/services/single_token_service.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart'; // Required for the Adapter
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> init() async {
  sl.registerLazySingleton(() => const FlutterSecureStorage());

  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);

  final logger = Logger(printer: PrettyPrinter(methodCount: 8, errorMethodCount: 15));
  sl.registerLazySingleton(() => logger);

  //  region N E T W O R K
  final internet = InternetConnection.createInstance();
  sl.registerSingleton<NetworkInfo>(
    NetworkInfo(internetConnection: internet)..hasInternetAccess,
    dispose: (param) async => await param.dispose(),
  );

  final dio = Dio(
    BaseOptions(
      // 10-15 seconds is usually enough for modern 5G/4G networks
      connectTimeout: const Duration(seconds: 15),

      // Total time allowed to receive the data after connection
      receiveTimeout: const Duration(seconds: 15),

      // Time allowed to upload your request data (important for file uploads)
      sendTimeout: const Duration(seconds: 10),
    ),
  );

  dio.interceptors.add(QueuedInterceptor());
  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      final client = HttpClient();
      client.maxConnectionsPerHost = 5;
      return client;
    },
  );
  sl.registerLazySingleton(() => dio);
  sl.registerLazySingleton(() => SingleTokenService(storage: sl(), client: sl(), logger: sl()));
  sl.registerLazySingleton(() => DioClientHelper(client: sl(), tokenService: sl(), logger: sl()));
  //  endregion

  //  region L O C A L     S O U R C E S
  sl.registerFactory<AccountLocalSource>(() => AccountLocalSourceImpl(tokenService: sl()));
  //  endregion

  //  region R E M O T E   S O U R C E S
  sl.registerFactory<AdsRemoteSource>(() => AdsRemoteSourceImpl(sl()));
  sl.registerFactory<PublishRemoteSource>(() => PublishRemoteSourceImpl(client: sl(), logger: sl()));
  sl.registerFactory<AccountRemoteSource>(() => AccountRemoteSourceImpl(client: sl(), logger: sl()));
  sl.registerFactory<AuthRemoteSource>(() => AuthRemoteSourceImpl(client: sl()));
  //  endregion

  //  region R E P O S I T O R I E S
  sl.registerLazySingleton<AdsContract>(() => AdsRepo(remoteSource: sl(), networkInfo: sl(), logger: sl()));
  sl.registerLazySingleton<PublishContract>(() => PublishRepo(remoteSource: sl(), networkInfo: sl(), logger: sl()));
  sl.registerLazySingleton<AccountContract>(
    () => AccountRepo(remoteSource: sl(), localSource: sl(), networkInfo: sl(), logger: sl()),
  );
  sl.registerLazySingleton<AuthContract>(
    () => AuthRepo(remoteSource: sl(), localSource: sl(), networkInfo: sl(), logger: sl()),
  );
  //  endregion

  //  region U S E C A S E S
  sl.registerFactory(() => AdsUsecases(adsContract: sl()));
  sl.registerFactory(() => PublishUsecases(publishContract: sl()));
  sl.registerFactory(() => AccountUsecases(accountContract: sl()));
  sl.registerFactory(() => AuthUsecases(authContract: sl()));
  //  endregion
}
