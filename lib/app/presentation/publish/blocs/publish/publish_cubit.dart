import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_request.dart';
import 'package:bazaar963/app/domain/usecases/publish_usecases.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

part 'publish_state.dart';

class PublishCubit extends Cubit<PublishState> {
  final PublishUsecases _usecases;
  final Logger _logger = sl();
  PublishCubit(this._usecases) : super(PublishState(request: PublishRequest.empty()));

  Future<void> getExtrasWithDetails({String? id}) async {
    emit(state.copyWith(isLoading: true));
    if (state.extra.cities.isEmpty || state.extra.models.isEmpty) {
      final either = await _usecases.getExtras();
      either.fold(
        (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
        (ex) => emit(state.copyWith(extra: ex, isLoading: id != null, isError: false)),
      );
    }
    if (id != null) {
      final either = await _usecases.getRequestDetails(id);
      either.fold(
        (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
        (veh) => emit(state.copyWith(request: veh, isLoading: false, isError: false)),
      );
    }
  }

  Future<void> addRequest(PublishRequest ad) async {
    emit(state.copyWith(isLoading: true));
    final either = await _usecases.addRequest(ad);
    either.fold(
      (l) => emit(state.copyWith(failure: l, isLoading: false, isError: true)),
      (_) => emit(state.copyWith(isDone: true, isLoading: false, isError: false)),
    );
  }

  Future<void> updateRequestWithImages(List<PublishImage> images) async {
    final oldImages = state.request.images;
    final req = state.request.copyWith(images: List.from(oldImages + images));

    emit(state.copyWith(request: req, isLoading: false, isError: false, failure: null, isDone: false));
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
