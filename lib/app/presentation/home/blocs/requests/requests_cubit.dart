import 'package:bazaar963/app/domain/entities/publish_request.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'requests_cubit.freezed.dart';
part 'requests_state.dart';

class RequestsCubit extends Cubit<RequestsState> {
  final AdsUsecases _usecases;
  RequestsCubit(this._usecases) : super(const RequestsState(requests: []));
  Future<void> getRequests() async {
    emit(state.copyWith(isLoading: true));
    final either = await _usecases.getRequests();
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, hasError: true)),
      (r) => emit(state.copyWith(requests: r, isLoading: false, hasError: false)),
    );
  }

  Future<void> addRequest(PublishRequest request) async {
    emit(state.copyWith(isLoading: true));
  }
}
