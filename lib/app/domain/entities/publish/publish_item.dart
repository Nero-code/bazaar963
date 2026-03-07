import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

class PublishItem {
  final VehicleAd ad; // Ad
  final PubStatus status; // pubStatus
  final String? message; // reason

  final bool canBoost;

  const PublishItem({required this.ad, required this.status, required this.message, required this.canBoost});
}
