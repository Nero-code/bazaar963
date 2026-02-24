import 'package:bazaar963/app/domain/entities/ads/car_specs.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:flutter/foundation.dart' as f;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'car_specs_dto.g.dart';

@JsonSerializable()
class CarSpecsDto {
  @JsonKey(defaultValue: Transmission.notSpecified)
  final Transmission transmission;
  @JsonKey(defaultValue: RegistrationType.notSpecified)
  final RegistrationType registrationType;
  @JsonKey(defaultValue: CarBodyType.notSpecified)
  final CarBodyType carBodyType;
  @JsonKey(defaultValue: DriveSystem.notSpecified)
  final DriveSystem driveSystem;
  final bool isModified;
  final String modificationDescription;
  final int seatsCount;
  final int doorsCount;
  @JsonKey(defaultValue: UsageType.notSpecified)
  final UsageType usageType;

  const CarSpecsDto({
    required this.transmission,
    required this.registrationType,
    required this.carBodyType,
    required this.driveSystem,
    required this.isModified,
    required this.modificationDescription,
    required this.seatsCount,
    required this.doorsCount,
    required this.usageType,
  });

  factory CarSpecsDto.fromJson(Map<String, dynamic> json) {
    if (f.kDebugMode) {
      for (final entry in json.entries) {
        print(
          '${entry.key} ${entry.value.runtimeType}: ${keys.firstWhere((e) => e == entry.key, orElse: () => 'NOT FOUND')}',
        );
      }
    }
    return _$CarSpecsDtoFromJson(json);
  }
  Map<String, dynamic> toJson() => _$CarSpecsDtoToJson(this);

  factory CarSpecsDto.fromEntity(CarSpecs e) => CarSpecsDto(
    transmission: e.transmission,
    registrationType: e.registrationType,
    carBodyType: e.carBodyType,
    driveSystem: e.driveSystem,
    isModified: e.isModified,
    modificationDescription: e.modificationDescription,
    seatsCount: e.seatsCount,
    doorsCount: e.doorsCount,
    usageType: e.usageType,
  );
  CarSpecs toEntity() => CarSpecs(
    transmission: transmission,
    registrationType: registrationType,
    carBodyType: carBodyType,
    driveSystem: driveSystem,
    isModified: isModified,
    modificationDescription: modificationDescription,
    seatsCount: seatsCount,
    doorsCount: doorsCount,
    usageType: usageType,
  );
}

final keys = const [
  'transmission',
  'registrationType',
  'carBodyType',
  'driveSystem',
  'isModified',
  'modificationDescription',
  'seatsCount',
  'doorsCount',
  'usageType',
];
