import 'package:bazaar963/core/errors/auth_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AuthContract {
  Future<Either<AuthFailure, Unit>> registerEmail({required String email});
  Future<Either<AuthFailure, Unit>> verifyCode({required String email, required String code});
}
