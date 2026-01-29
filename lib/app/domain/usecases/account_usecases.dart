import 'package:bazaar963/app/domain/contracts/account/account_contract.dart';
import 'package:bazaar963/app/domain/entities/profile/profile.dart';
import 'package:bazaar963/core/errors/account_failures.dart';
import 'package:dartz/dartz.dart';

class AccountUsecases {
  const AccountUsecases({required AccountContract accountContract}) : _accountContract = accountContract;
  final AccountContract _accountContract;

  Future<Either<AccountFailure, Profile>> getProfile() => _accountContract.getProfile();

  Future<Either<AccountFailure, Unit>> isLogged() => _accountContract.isLogged();

  Future<Either<AccountFailure, Unit>> logout() => _accountContract.logout();

  Future<Either<AccountFailure, Unit>> saveProfile(Profile p, bool isCreate) =>
      _accountContract.saveProfile(p, isCreate);
}
