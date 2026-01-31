// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'motor_specs_filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MotorSpecsFilter _$MotorSpecsFilterFromJson(Map<String, dynamic> json) =>
    MotorSpecsFilter(
      suspension: $enumDecodeNullable(_$SuspensionEnumMap, json['suspension']),
      isRegistered: json['isRegistered'] as bool?,
      color: json['color'] as String?,
      motorBodyType: $enumDecodeNullable(
        _$MotorBodyTypeEnumMap,
        json['motorBodyType'],
      ),
      motorTransmission: $enumDecodeNullable(
        _$MotorTransmissionEnumMap,
        json['motorTransmission'],
      ),
      isModified: json['isModified'] as bool?,
      modDescription: json['modDescription'] as String?,
    );

Map<String, dynamic> _$MotorSpecsFilterToJson(
  MotorSpecsFilter instance,
) => <String, dynamic>{
  'suspension': _$SuspensionEnumMap[instance.suspension],
  'isRegistered': instance.isRegistered,
  'color': instance.color,
  'motorBodyType': _$MotorBodyTypeEnumMap[instance.motorBodyType],
  'motorTransmission': _$MotorTransmissionEnumMap[instance.motorTransmission],
  'isModified': instance.isModified,
  'modDescription': instance.modDescription,
};

const _$SuspensionEnumMap = {
  Suspension.notSpecified: 'notSpecified',
  Suspension.manual: 'manual',
  Suspension.automatic: 'automatic',
};

const _$MotorBodyTypeEnumMap = {
  MotorBodyType.notSpecified: 'notSpecified',
  MotorBodyType.chrome: 'chrome',
  MotorBodyType.carbonFiber: 'carbonFiber',
  MotorBodyType.steel: 'steel',
  MotorBodyType.aluminum: 'aluminum',
};

const _$MotorTransmissionEnumMap = {
  MotorTransmission.notSpecified: 'notSpecified',
  MotorTransmission.manual: 'manual',
  MotorTransmission.automatic: 'automatic',
  MotorTransmission.semiAutomatic: 'semiAutomatic',
};
