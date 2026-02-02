import 'package:bazaar963/app/domain/enums/enums.dart';

class PublishRequest {
  final String adImageUrl;
  final PubStatus status;
  final String message;

  const PublishRequest({required this.adImageUrl, required this.status, required this.message});
}
