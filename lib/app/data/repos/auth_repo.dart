import 'package:bazaar963/app/data/sources/local/account_local_source.dart';
import 'package:bazaar963/app/data/sources/remote/auth_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/auth/auth_contract.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/core/errors/auth_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class AuthRepo implements AuthContract {
  final AuthRemoteSource remoteSource;
  final AccountLocalSource localSource;
  final NetworkInfo networkInfo;
  final Logger logger;

  const AuthRepo({
    required this.remoteSource,
    required this.localSource,
    required this.networkInfo,
    required this.logger,
  });

  @override
  Future<Either<AuthFailure, Unit>> registerEmail({required String email}) async {
    return _handleRequest(() => remoteSource.registerEmail(email), (res) => unit);
  }

  @override
  Future<Either<AuthFailure, Unit>> verifyCode({required String email, required String code}) {
    return _handleRequest(() => remoteSource.verifyCode(email, code), (token) {
      localSource.saveUser(token, DateTime.now().add(const Duration(days: 30)));
      return unit;
    });
  }

  /// A reusable wrapper for handling API requests and their specific errors.
  Future<Either<AuthFailure, R>> _handleRequest<T, R>(Future<T> Function() request, R Function(T res) onSuccess) async {
    if (await networkInfo.hasInternetAccess) {
      try {
        final res = await request();
        return Right(onSuccess(res));
      } on DioException catch (e) {
        logger.e('DioException in _handleRequest', error: e, stackTrace: e.stackTrace);
        switch (e.type) {
          case DioExceptionType.connectionError:
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            return const Left(AuthFailure.noInternetConnection());
          case DioExceptionType.badResponse:
            if (e.response?.statusCode != null) {
              if (e.response!.statusCode! >= 500) {
                return const Left(AuthFailure.unexpectedError());
              }
              if (e.response!.statusCode! == 456) {
                return const Left(AuthFailure.invalidEmail());
              }
              if (e.response!.statusCode! == 457) {
                return const Left(AuthFailure.invalidCode());
              }
            }
            break; // Fall through for other status codes
          default:
            break; // Fall through for other types like 'cancel'
        }
        return const Left(AuthFailure.unexpectedError()); // Default for unhandled Dio errors
      } catch (e) {
        logger.e('Error from `AdsRepo` -> `getAds`', error: e);
        return const Left(AuthFailure.unexpectedError());
      }
    }
    return const Left(AuthFailure.noInternetConnection());
  }
}
