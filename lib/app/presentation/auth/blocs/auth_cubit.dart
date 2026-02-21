import 'package:bazaar963/app/domain/usecases/auth_usecases.dart';
import 'package:bazaar963/core/errors/auth_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_cubit.freezed.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthUsecases _usecases;
  AuthCubit(this._usecases) : super(const AuthState.initial());

  Future<void> registerEmail({required String email}) async {
    emit(const AuthState.loading());
    final either = await _usecases.registerEmail(email: email);
    either.fold((l) => emit(AuthState.error(failure: l)), (r) => emit(const AuthState.codeSent()));
  }

  Future<void> verifyCode({required String email, required String code}) async {
    emit(const AuthState.loading());
    final either = await _usecases.verifyCode(email: email, code: code);
    either.fold((l) => emit(AuthState.error(failure: l)), (r) => emit(const AuthState.done()));
  }
}
