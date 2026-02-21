// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'motor_specs_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MotorSpecsDto _$MotorSpecsDtoFromJson(Map<String, dynamic> json) => MotorSpecsDto(
  isRegistered: json['isRegistered'] as bool,
  motorBodyType: $enumDecode(_$MotorBodyTypeEnumMap, json['motorBodyType']),
  motorTransmission: $enumDecode(_$MotorTransmissionEnumMap, json['motorTransmission']),
  isModified: json['isModified'] as bool,
  modDescription: json['modDescription'] as String?,
);

Map<String, dynamic> _$MotorSpecsDtoToJson(MotorSpecsDto instance) => <String, dynamic>{
  'isRegistered': instance.isRegistered,
  'motorBodyType': _$MotorBodyTypeEnumMap[instance.motorBodyType]!,
  'motorTransmission': _$MotorTransmissionEnumMap[instance.motorTransmission]!,
  'isModified': instance.isModified,
  'modDescription': instance.modDescription,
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
