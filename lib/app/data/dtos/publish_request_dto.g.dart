// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publish_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublishRequestDto _$PublishRequestDtoFromJson(Map<String, dynamic> json) =>
    PublishRequestDto(
      ad: VehicleAdDto.fromJson(json['ad'] as Map<String, dynamic>),
      status: $enumDecode(_$PubStatusEnumMap, json['status']),
      message: json['message'] as String,
    );

Map<String, dynamic> _$PublishRequestDtoToJson(PublishRequestDto instance) =>
    <String, dynamic>{
      'ad': instance.ad.toJson(),
      'status': _$PubStatusEnumMap[instance.status]!,
      'message': instance.message,
    };

const _$PubStatusEnumMap = {
  PubStatus.notSpecified: 'notSpecified',
  PubStatus.accepted: 'accepted',
  PubStatus.rejected: 'rejected',
  PubStatus.pending: 'pending',
  PubStatus.closed: 'closed',
};
