import 'package:bazaar963/app/domain/contracts/publish/publish_contract.dart';
import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_item.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_request.dart';
import 'package:bazaar963/app/services/client_helper.dart';
import 'package:bazaar963/core/errors/publish_failures.dart';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';

class PublishUsecases {
  const PublishUsecases({required PublishContract publishContract}) : _repo = publishContract;
  final PublishContract _repo;

  Future<Either<PublishFailure, List<PublishItem>>> getRequests({required int page}) =>
      _repo.getPublishRequests(page: page);
  Future<Either<PublishFailure, PublishRequest>> getRequestDetails(String id) => _repo.getPublishRequestDetails(id);

  Future<Either<PublishFailure, Extra>> getExtras() => _repo.getExtras();

  Future<Either<PublishFailure, Unit>> boostAd(String id) => _repo.boostAd(id);

  Stream<Result<PublishImage>> uploadImage(List<XFile> images) => _repo.uploadImages(images);
  Future<Either<PublishFailure, Unit>> addRequest(PublishRequest ad) => _repo.addRequest(ad: ad);
  Future<Either<PublishFailure, Unit>> deleteRequest(String requestId) => _repo.deleteRequest(requestId: requestId);
}
