import 'package:bazaar963/app/domain/usecases/account_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_cubit.freezed.dart';
part 'account_state.dart';

class AccountCubit extends Cubit<AccountState> {
  final AccountUsecases _usecases;
  AccountCubit(this._usecases) : super(const AccountState.unauthenticated());

  void checkAuthStatus() async {
    final either = await _usecases.isLogged();
    either.fold((l) => emit(const AccountState.unauthenticated()), (r) => emit(const AccountState.logged()));
  }

  void logout() async {
    final either = await _usecases.logout();
    either.fold((l) => emit(state), (r) => emit(const AccountState.unauthenticated()));
  }
}
