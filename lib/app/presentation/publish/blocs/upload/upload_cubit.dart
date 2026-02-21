import 'dart:async';

import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/app/domain/usecases/publish_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

part 'upload_cubit.freezed.dart';
part 'upload_state.dart';

class UploadCubit extends Cubit<UploadState> {
  final PublishUsecases _usecases;
  StreamSubscription? _subscription;
  UploadCubit(this._usecases) : super(const UploadState.initial());

  void uploadImages(List<XFile> images) async {
    final uploadedImages = <PublishImage>[];
    _subscription = _usecases.uploadImage(images).listen((result) {
      if (result.error != null) {
        // Error
        emit(UploadState.error(message: result.error ?? ''));
        return;
      }
      if (result.progress > -1) {
        if (result.data != null) {
          uploadedImages.add(result.data!);
        }
        emit(
          UploadState.progress(
            progress: result.progress,
            isDone: uploadedImages.length == images.length,
            images: List.from(uploadedImages),
          ),
        );
      }
    });
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
