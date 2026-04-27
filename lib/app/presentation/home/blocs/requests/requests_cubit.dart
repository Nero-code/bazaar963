import 'package:bazaar963/app/domain/entities/publish/publish_item.dart';
import 'package:bazaar963/app/domain/usecases/publish_usecases.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'requests_cubit.freezed.dart';
part 'requests_state.dart';

class RequestsCubit extends Cubit<RequestsState> {
  final PublishUsecases _usecases;
  RequestsCubit(this._usecases) : super(const RequestsState(requests: []));
  Future<void> getRequests({int page = 1}) async {
    emit(state.copyWith(failure: null, isLoading: true, hasError: false));
    final either = await _usecases.getRequests(page: page);
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, hasError: true)),
      (r) => emit(state.copyWith(requests: r, isLoading: false, hasError: false, page: 1)),
    );
  }

  Future<void> loadMoreRequests({required int page}) async {
    emit(state.copyWith(failure: null, isLoading: true, hasError: false));
    final either = await _usecases.getRequests(page: page);
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, hasError: true)),
      (r) => emit(state.copyWith(requests: state.requests + r, isLoading: false, hasError: false, page: page)),
    );
  }

  Future<void> boostAd({required int id}) async {
    emit(state.copyWith(failure: null, isLoading: true, hasError: false));
    final either = await _usecases.boostAd('$id');
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, hasError: true)),
      (r) => emit(state.copyWith(failure: null, isLoading: false, hasError: false)),
    );
  }
}
