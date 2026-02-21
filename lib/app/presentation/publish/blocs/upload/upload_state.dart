part of 'upload_cubit.dart';

@freezed
abstract class UploadState with _$UploadState {
  const factory UploadState.initial() = _Initial;
  const factory UploadState.progress({
    required double progress,
    @Default(false) bool isDone,
    @Default([]) List<PublishImage> images,
  }) = _Progress;
  const factory UploadState.error({required String message}) = _Error;
}
