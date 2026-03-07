// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publish_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublishItemDto _$PublishItemDtoFromJson(Map<String, dynamic> json) => PublishItemDto(
  ad: VehicleAdDto.fromJson(json['vehicleAdResponse'] as Map<String, dynamic>),
  status: $enumDecode(_$PubStatusEnumMap, json['pubStatus']),
  message: json['reasone'] as String?,
  canBoost: json['canBoost'],
);

Map<String, dynamic> _$PublishItemDtoToJson(PublishItemDto instance) => <String, dynamic>{
  'vehicleAdResponse': instance.ad.toJson(),
  'pubStatus': _$PubStatusEnumMap[instance.status]!,
  'reasone': instance.message,
  'canBoost': instance.canBoost,
};

const _$PubStatusEnumMap = {
  PubStatus.notSpecified: 'notSpecified',
  PubStatus.accepted: 'accepted',
  PubStatus.rejected: 'rejected',
  PubStatus.pending: 'pending',
  PubStatus.closed: 'closed',
};
