// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_specs_filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarSpecsFilter _$CarSpecsFilterFromJson(
  Map<String, dynamic> json,
) => CarSpecsFilter(
  transmission: $enumDecodeNullable(
    _$TransmissionEnumMap,
    json['transmission'],
  ),
  registrationType: $enumDecodeNullable(
    _$RegistrationTypeEnumMap,
    json['registrationType'],
  ),
  carBodyType: $enumDecodeNullable(_$CarBodyTypeEnumMap, json['carBodyType']),
  driveSystem: $enumDecodeNullable(_$DriveSystemEnumMap, json['driveSystem']),
  isModified: json['isModified'] as bool?,
  modificationDescription: json['modificationDescription'] as String?,
  seatsCount: (json['seatsCount'] as num?)?.toInt(),
  doorsCount: (json['doorsCount'] as num?)?.toInt(),
  usageType: $enumDecodeNullable(_$UsageTypeEnumMap, json['usageType']),
);

Map<String, dynamic> _$CarSpecsFilterToJson(CarSpecsFilter instance) =>
    <String, dynamic>{
      'transmission': _$TransmissionEnumMap[instance.transmission],
      'registrationType': _$RegistrationTypeEnumMap[instance.registrationType],
      'carBodyType': _$CarBodyTypeEnumMap[instance.carBodyType],
      'driveSystem': _$DriveSystemEnumMap[instance.driveSystem],
      'isModified': instance.isModified,
      'modificationDescription': instance.modificationDescription,
      'seatsCount': instance.seatsCount,
      'doorsCount': instance.doorsCount,
      'usageType': _$UsageTypeEnumMap[instance.usageType],
    };

const _$TransmissionEnumMap = {
  Transmission.notSpecified: 'notSpecified',
  Transmission.manual: 'manual',
  Transmission.automatic: 'automatic',
  Transmission.cvt: 'cvt',
  Transmission.dualClutch: 'dualClutch',
};

const _$RegistrationTypeEnumMap = {
  RegistrationType.notSpecified: 'notSpecified',
  RegistrationType.publicReg: 'publicReg',
  RegistrationType.privateReg: 'privateReg',
};

const _$CarBodyTypeEnumMap = {
  CarBodyType.notSpecified: 'notSpecified',
  CarBodyType.sedan: 'sedan',
  CarBodyType.hatchback: 'hatchback',
  CarBodyType.station: 'station',
  CarBodyType.coupe: 'coupe',
  CarBodyType.convertible: 'convertible',
  CarBodyType.suv: 'suv',
  CarBodyType.offRoad: 'offRoad',
};

const _$DriveSystemEnumMap = {
  DriveSystem.notSpecified: 'notSpecified',
  DriveSystem.fwd: 'fwd',
  DriveSystem.rwd: 'rwd',
  DriveSystem.awd: 'awd',
  DriveSystem.fourWD: 'fourWD',
};

const _$UsageTypeEnumMap = {
  UsageType.notSpecified: 'notSpecified',
  UsageType.internalUsage: 'internalUsage',
  UsageType.externalUsage: 'externalUsage',
  UsageType.personal: 'personal',
};
