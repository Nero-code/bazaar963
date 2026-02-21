// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_specs_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TruckSpecsDto _$TruckSpecsDtoFromJson(Map<String, dynamic> json) => TruckSpecsDto(
  axisCount: (json['axisCount'] as num).toInt(),
  backstorageLength: (json['backstorageLength'] as num).toDouble(),
  backstorageHeight: (json['backstorageHeight'] as num).toDouble(),
  trucksUsageType: $enumDecode(_$TrucksUsageTypeEnumMap, json['trucksUsageType']),
  truckBodyType: $enumDecode(_$TruckBodyTypeEnumMap, json['truckBodyType']),
  isRegistered: (json['isRegistered']),
  payload: (json['payload'] as num).toDouble(),
);

Map<String, dynamic> _$TruckSpecsDtoToJson(TruckSpecsDto instance) => <String, dynamic>{
  'axisCount': instance.axisCount,
  'backstorageLenght': instance.backstorageLength,
  'backstorageHeight': instance.backstorageHeight,
  'trucksUsageType': _$TrucksUsageTypeEnumMap[instance.trucksUsageType]!,
  'truckBodyType': _$TruckBodyTypeEnumMap[instance.truckBodyType]!,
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
