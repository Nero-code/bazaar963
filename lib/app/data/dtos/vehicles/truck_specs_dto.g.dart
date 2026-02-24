// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_specs_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TruckSpecsDto _$TruckSpecsDtoFromJson(Map<String, dynamic> json) =>
    TruckSpecsDto(
      axisCount: (json['axisCount'] as num?)?.toInt() ?? 0,
      backstorageLength: (json['backstorageLength'] as num?)?.toDouble() ?? 0,
      backstorageHeight: (json['backstorageHeight'] as num?)?.toDouble() ?? 0,
      trucksUsageType:
          $enumDecodeNullable(
            _$TrucksUsageTypeEnumMap,
            json['trucksUsageType'],
          ) ??
          TrucksUsageType.notSpecified,
      truckBodyType:
          $enumDecodeNullable(_$TruckBodyTypeEnumMap, json['truckBodyType']) ??
          TruckBodyType.notSpecified,
      isRegistered: json['isRegistered'] as bool? ?? false,
      payload: (json['payload'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$TruckSpecsDtoToJson(TruckSpecsDto instance) =>
    <String, dynamic>{
      'axisCount': instance.axisCount,
      'backstorageLength': instance.backstorageLength,
      'backstorageHeight': instance.backstorageHeight,
      'trucksUsageType': _$TrucksUsageTypeEnumMap[instance.trucksUsageType]!,
      'truckBodyType': _$TruckBodyTypeEnumMap[instance.truckBodyType]!,
      'isRegistered': instance.isRegistered,
      'payload': instance.payload,
    };

const _$TrucksUsageTypeEnumMap = {
  TrucksUsageType.notSpecified: 'notSpecified',
  TrucksUsageType.personal: 'personal',
  TrucksUsageType.heavyTransport: 'heavyTransport',
  TrucksUsageType.waterTanker: 'waterTanker',
  TrucksUsageType.refrigerated: 'refrigerated',
  TrucksUsageType.furnitureMoving: 'furnitureMoving',
  TrucksUsageType.construction: 'construction',
};

const _$TruckBodyTypeEnumMap = {
  TruckBodyType.notSpecified: 'notSpecified',
  TruckBodyType.refrigerated: 'refrigerated',
  TruckBodyType.closed: 'closed',
  TruckBodyType.open: 'open',
  TruckBodyType.tanker: 'tanker',
  TruckBodyType.chassis: 'chassis',
  TruckBodyType.tipper: 'tipper',
  TruckBodyType.pickup: 'pickup',
};
