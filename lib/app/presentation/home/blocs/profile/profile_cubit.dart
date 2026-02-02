import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/app/domain/usecases/account_usecases.dart';
import 'package:bazaar963/core/errors/account_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_cubit.freezed.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final AccountUsecases _usecases;
  ProfileCubit(this._usecases) : super(const ProfileState());
  Future<void> getProfile() async {
    emit(state.copyWith(isLoading: true));
    final either = await _usecases.getProfile();
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
      (r) => emit(state.copyWith(profile: r, isLoading: false, isError: false)),
    );
  }

  Future<void> saveProfile(Profile profile) async {
    emit(state.copyWith(isLoading: true));
    final either = await _usecases.saveProfile(profile, profile.id == 'new');
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
      (r) => emit(state.copyWith(profile: r, isLoading: false, isError: false)),
    );
  }
}
