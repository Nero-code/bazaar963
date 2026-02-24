import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_item.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_request.dart';
import 'package:bazaar963/app/services/client_helper.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

abstract class PublishContract {
  //  PublishContract
  Future<Either<PublishFailure, List<PublishItem>>> getPublishRequests({required int page});
  Future<Either<PublishFailure, PublishRequest>> getPublishRequestDetails(String id);

  Future<Either<PublishFailure, Extra>> getExtras();

  Stream<Result<PublishImage>> uploadImages(List<XFile> images);
  Future<Either<PublishFailure, Unit>> addRequest({required PublishRequest ad});
  Future<Either<PublishFailure, Unit>> deleteRequest({required String requestId});

  Future<Either<PublishFailure, Unit>> boostAd(String id);
}
