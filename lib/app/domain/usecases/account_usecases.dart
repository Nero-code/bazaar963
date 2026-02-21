import 'package:bazaar963/app/domain/contracts/account/account_contract.dart';
import 'package:bazaar963/app/domain/entities/package.dart';
import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/core/errors/account_failures.dart';
import 'package:bazaar963/core/errors/package_failures.dart';
import 'package:bazaar963/core/errors/profile_failures.dart';
import 'package:dartz/dartz.dart';

class AccountUsecases {
  const AccountUsecases({required AccountContract accountContract}) : _accountContract = accountContract;
  final AccountContract _accountContract;

  Future<Either<AccountFailure, Unit>> isLogged() => _accountContract.isLogged();

  Future<Either<AccountFailure, Unit>> logout() => _accountContract.logout();

  Future<Either<ProfileFailure, Profile>> getProfile() => _accountContract.getProfile();
  Future<Either<ProfileFailure, Profile>> saveProfile(Profile p, bool isCreate) =>
      _accountContract.saveProfile(p, isCreate);

  Future<Either<PackageFailure, Package>> getMyPackage() => _accountContract.getMyPackage();
}
