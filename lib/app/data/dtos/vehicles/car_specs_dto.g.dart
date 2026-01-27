// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_specs_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarSpecsDto _$CarSpecsDtoFromJson(Map<String, dynamic> json) => CarSpecsDto(
  id: (json['id'] as num).toInt(),
  vehicleId: (json['vehicleId'] as num).toInt(),
  transmission: $enumDecode(_$TransmissionEnumMap, json['transmission']),
  registrationType: $enumDecode(
    _$RegistrationTypeEnumMap,
    json['registrationType'],
  ),
  carBodyType: $enumDecode(_$CarBodyTypeEnumMap, json['carBodyType']),
  driveSystem: $enumDecode(_$DriveSystemEnumMap, json['driveSystem']),
  isModified: json['isModified'] as bool,
  modificationDescription: json['modificationDescription'] as String,
  seatsCount: (json['seatsCount'] as num).toInt(),
  doorsCount: (json['doorsCount'] as num).toInt(),
  usageType: $enumDecode(_$UsageTypeEnumMap, json['usageType']),
);

Map<String, dynamic> _$CarSpecsDtoToJson(CarSpecsDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicleId': instance.vehicleId,
      'transmission': _$TransmissionEnumMap[instance.transmission]!,
      'registrationType': _$RegistrationTypeEnumMap[instance.registrationType]!,
      'carBodyType': _$CarBodyTypeEnumMap[instance.carBodyType]!,
      'driveSystem': _$DriveSystemEnumMap[instance.driveSystem]!,
      'isModified': instance.isModified,
      'modificationDescription': instance.modificationDescription,
      'seatsCount': instance.seatsCount,
      'doorsCount': instance.doorsCount,
      'usageType': _$UsageTypeEnumMap[instance.usageType]!,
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
