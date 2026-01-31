// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'truck_specs_filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TruckSpecsFilter _$TruckSpecsFilterFromJson(Map<String, dynamic> json) =>
    TruckSpecsFilter(
      axisCount: (json['axisCount'] as num?)?.toInt(),
      backstorageLength: (json['backstorageLength'] as num?)?.toDouble(),
      backstorageHeight: (json['backstorageHeight'] as num?)?.toDouble(),
      trucksUsageType: $enumDecodeNullable(
        _$TrucksUsageTypeEnumMap,
        json['trucksUsageType'],
      ),
      truckBodyType: $enumDecodeNullable(
        _$TruckBodyTypeEnumMap,
        json['truckBodyType'],
      ),
    );

Map<String, dynamic> _$TruckSpecsFilterToJson(TruckSpecsFilter instance) =>
    <String, dynamic>{
      'axisCount': instance.axisCount,
      'backstorageLength': instance.backstorageLength,
      'backstorageHeight': instance.backstorageHeight,
      'trucksUsageType': _$TrucksUsageTypeEnumMap[instance.trucksUsageType],
      'truckBodyType': _$TruckBodyTypeEnumMap[instance.truckBodyType],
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
