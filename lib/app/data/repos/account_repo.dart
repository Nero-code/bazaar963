import 'package:bazaar963/app/data/dtos/profile/profile_dto.dart';
import 'package:bazaar963/app/data/sources/local/account_local_source.dart';
import 'package:bazaar963/app/data/sources/remote/account_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/account/account_contract.dart';
import 'package:bazaar963/app/domain/entities/package.dart';
import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/core/errors/account_failures.dart';
import 'package:bazaar963/core/errors/package_failures.dart';
import 'package:bazaar963/core/errors/profile_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class AccountRepo implements AccountContract {
  final AccountLocalSource _localSource;
  final AccountRemoteSource _remoteSource;
  final NetworkInfo _networkInfo;
  final Logger _logger;
  const AccountRepo({
    required AccountLocalSource localSource,
    required AccountRemoteSource remoteSource,
    required NetworkInfo networkInfo,
    required Logger logger,
  }) : _localSource = localSource,
       _remoteSource = remoteSource,
       _networkInfo = networkInfo,
       _logger = logger;

  @override
  Future<Either<ProfileFailure, Profile>> getProfile() {
    return _handleRequest(() => _remoteSource.getProfile(), (res) => res.toEntity());
  }

  @override
  Future<Either<ProfileFailure, Profile>> saveProfile(Profile p, bool isCreate) {
    print('------------------------------------------------');
    print(isCreate);
    print('------------------------------------------------');
    return _handleRequest(() async {
      int res = p.id;
      if (isCreate) {
        res = await _remoteSource.createProfile(ProfileDto.fromEntity(p));
      } else {
        await _remoteSource.updateProfile(ProfileDto.fromEntity(p));
      }
      return p.copyWith(id: res);
    }, (res) => res);
  }

  @override
  Future<Either<AccountFailure, Unit>> isLogged() async {
    final heHas = await _localSource.isLogged();
    if (heHas) {
      return const Right(unit);
    }
    return const Left(AccountFailure.unauthenticated());
  }

  @override
  Future<Either<AccountFailure, Unit>> logout() async {
    await _localSource.logout();
    return const Right(unit);
  }

  @override
  Future<Either<PackageFailure, Package>> getMyPackage() async {
    return _handlePackageRequest(() => _remoteSource.getMyPackage(), (res) => res.toEntity());
  }

  /// A reusable wrapper for handling API requests and their specific errors.
  Future<Either<ProfileFailure, R>> _handleRequest<T, R>(
    Future<T> Function() request,
    R Function(T res) onSuccess,
  ) async {
    if (await _networkInfo.hasInternetAccess) {
      try {
        final res = await request();
        return Right(onSuccess(res));
      } on DioException catch (e) {
        _logger.e('DioException in _handleRequest', error: e);
        switch (e.type) {
          case DioExceptionType.connectionError:
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            return const Left(ProfileFailure.noInternetConnection());
          case DioExceptionType.badResponse:
            if (e.response?.statusCode != null) {
              if (e.response!.statusCode! >= 500) {
                return const Left(ProfileFailure.serverError());
              }
              if (e.response!.statusCode! == 404) {
                return const Left(ProfileFailure.noProfileFound());
              }
            }
            break; // Fall through for other status codes
          default:
            break; // Fall through for other types like 'cancel'
        }
        return const Left(ProfileFailure.unexpectedError()); // Default for unhandled Dio errors
      } catch (e, s) {
        _logger.e('Error from `AdsRepo` -> `getAds`', error: e, stackTrace: s);
        return const Left(ProfileFailure.unexpectedError());
      }
    }
    return const Left(ProfileFailure.noInternetConnection());
  }

  Future<Either<PackageFailure, R>> _handlePackageRequest<T, R>(
    Future<T> Function() request,
    R Function(T res) onSuccess,
  ) async {
    if (await _networkInfo.hasInternetAccess) {
      try {
        final res = await request();
        return Right(onSuccess(res));
      } on DioException catch (e) {
        _logger.e('DioException in _handleRequest', error: e);
        switch (e.type) {
          case DioExceptionType.connectionError:
          case DioExceptionType.connectionTimeout:
          case DioExceptionType.sendTimeout:
          case DioExceptionType.receiveTimeout:
            return const Left(PackageFailure.noInternetConnection());
          case DioExceptionType.badResponse:
            if (e.response?.statusCode != null) {
              if (e.response!.statusCode! >= 500) {
                return const Left(PackageFailure.serverError());
              }
              if (e.response!.statusCode! == 404) {
                return const Left(PackageFailure.noPackAvailable());
              }
            }
            break; // Fall through for other status codes
          default:
            break; // Fall through for other types like 'cancel'
        }
        return const Left(PackageFailure.unexpectedError()); // Default for unhandled Dio errors
      } catch (e) {
        _logger.e('Error from `AdsRepo` -> `getAds`', error: e);
        return const Left(PackageFailure.unexpectedError());
      }
    }
    return const Left(PackageFailure.noInternetConnection());
  }
}
