import 'package:bazaar963/app/data/dtos/vehicles/vehicle_ad_dto.dart';
import 'package:bazaar963/app/domain/entities/publish/publish_item.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'publish_item_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class PublishItemDto {
  @JsonKey(name: 'vehicleAdResponse')
  final VehicleAdDto ad;
  @JsonKey(name: 'pubStatus')
  final PubStatus status;
  @JsonKey(name: 'reasone')
  final String? message;

  const PublishItemDto({required this.ad, required this.status, required this.message});

  factory PublishItemDto.fromJson(Map<String, dynamic> json) => _$PublishItemDtoFromJson(json);
  Map<String, dynamic> toJson() => _$PublishItemDtoToJson(this);

  factory PublishItemDto.fromEntity(PublishItem pr) =>
      PublishItemDto(ad: VehicleAdDto.fromEntity(pr.ad), status: pr.status, message: pr.message);
  PublishItem toEntity() => PublishItem(ad: ad.toEntity(), status: status, message: message);
}
