import 'package:bazaar963/app/data/sources/remote/account_remote_source.dart';
import 'package:bazaar963/app/domain/contracts/account/account_contract.dart';
import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/app/services/network_info.dart';
import 'package:bazaar963/core/errors/account_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:logger/logger.dart';

class AccountRepo implements AccountContract {
  const AccountRepo({
    required AccountRemoteSource remoteSource,
    required NetworkInfo networkInfo,
    required Logger logger,
  }) : _remoteSource = remoteSource,
       _networkInfo = networkInfo,
       _logger = logger;

  final AccountRemoteSource _remoteSource;
  final NetworkInfo _networkInfo;
  final Logger _logger;

  @override
  Future<Either<AccountFailure, Profile>> getProfile() {
    // TODO: implement getProfile
    throw UnimplementedError();
  }

  @override
  Future<Either<AccountFailure, Unit>> isLogged() {
    // TODO: implement isLogged
    throw UnimplementedError();
  }

  @override
  Future<Either<AccountFailure, Unit>> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<Either<AccountFailure, Profile>> saveProfile(Profile p, bool isCreate) {
    // TODO: implement saveProfile
    throw UnimplementedError();
  }
}
