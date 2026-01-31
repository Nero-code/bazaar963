import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

class PublishRequest {
  final VehicleAd ad;
  final PubStatus status;
  final String message;

  const PublishRequest({required this.ad, required this.status, required this.message});
}
