import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'publish_state.dart';

class PublishCubit extends Cubit<PublishState> {
  final AdsUsecases _usecases;
  PublishCubit(this._usecases) : super(const PublishState());

  Future<void> getRequestDetails(String reqId) async {
    emit(state.copyWith(isLoading: true));
    final either = await _usecases.getRequestDetails(reqId);
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
      (veh) => emit(state.copyWith(ad: veh, isLoading: false, isError: false)),
    );
  }

  Future<void> addRequest(VehicleFull ad) async {
    emit(state.copyWith(isLoading: true));
    final either = await _usecases.addRequest(ad);
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
      (_) => emit(state.copyWith(isDone: true, isLoading: false, isError: false)),
    );
  }

  Future<void> deleteRequest(String reqId) async {
    emit(state.copyWith(isLoading: true));
    final either = await _usecases.deleteRequest(reqId);
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
      (_) => emit(state.copyWith(isDone: true, isLoading: false, isError: false)),
    );
  }
}
