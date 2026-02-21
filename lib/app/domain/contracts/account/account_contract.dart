import 'package:bazaar963/app/domain/entities/package.dart';
import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/core/errors/account_failures.dart';
import 'package:bazaar963/core/errors/package_failures.dart';
import 'package:bazaar963/core/errors/profile_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AccountContract {
  Future<Either<AccountFailure, Unit>> isLogged();
  Future<Either<AccountFailure, Unit>> logout();
  Future<Either<ProfileFailure, Profile>> getProfile();
  Future<Either<ProfileFailure, Profile>> saveProfile(Profile p, bool isCreate);

  Future<Either<PackageFailure, Package>> getMyPackage();
}
