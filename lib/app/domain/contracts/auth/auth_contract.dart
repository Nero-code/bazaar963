import 'package:bazaar963/app/domain/entities/profile/account.dart';
import 'package:bazaar963/core/errors/auth_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AuthContract {
  Future<Either<AuthFailure, Unit>> registerEmail({required String email});
  Future<Either<AuthFailure, Account>> verifyCode({required String email, required String code});
}
