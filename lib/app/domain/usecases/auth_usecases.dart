import 'package:bazaar963/app/domain/contracts/auth/auth_contract.dart';
import 'package:bazaar963/app/domain/entities/profile/account.dart';
import 'package:bazaar963/core/errors/auth_failures.dart';
import 'package:dartz/dartz.dart';

class AuthUsecases {
  final AuthContract _authContract;
  const AuthUsecases({required AuthContract authContract}) : _authContract = authContract;

  Future<Either<AuthFailure, Unit>> registerEmail({required String email}) => _authContract.registerEmail(email: email);
  Future<Either<AuthFailure, Account>> verifyCode({required String email, required String code}) =>
      _authContract.verifyCode(email: email, code: code);
}
