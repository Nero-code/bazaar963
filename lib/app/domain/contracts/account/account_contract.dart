import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/core/errors/account_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AccountContract {
  Future<Either<AccountFailure, Unit>> isLogged();
  Future<Either<AccountFailure, Unit>> logout();
  Future<Either<AccountFailure, Profile>> getProfile();
  Future<Either<AccountFailure, Profile>> saveProfile(Profile p, bool isCreate);
}
