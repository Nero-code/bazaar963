import 'package:bazaar963/app/data/dtos/vehicles/vehicle_ad_dto.dart';
import 'package:bazaar963/app/domain/entities/publish_request.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'publish_request_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class PublishRequestDto {
  final VehicleAdDto ad;
  final PubStatus status;
  final String message;

  const PublishRequestDto({required this.ad, required this.status, required this.message});

  factory PublishRequestDto.fromJson(Map<String, dynamic> json) => _$PublishRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$PublishRequestDtoToJson(this);

  factory PublishRequestDto.fromEntity(PublishRequest pr) =>
      PublishRequestDto(ad: VehicleAdDto.fromEntity(pr.ad), status: pr.status, message: pr.message);
  PublishRequest toEntity() => PublishRequest(ad: ad.toEntity(), status: status, message: message);
}
