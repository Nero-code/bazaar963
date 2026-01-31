import 'package:bazaar963/app/domain/entities/ads/car_specs.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'car_specs_dto.g.dart';

@JsonSerializable()
class CarSpecsDto {
  final int id;
  final int vehicleId;
  final Transmission transmission;
  final RegistrationType registrationType;
  final CarBodyType carBodyType;
  final DriveSystem driveSystem;
  final bool isModified;
  final String modificationDescription;
  final int seatsCount;
  final int doorsCount;
  final UsageType usageType;
  const CarSpecsDto({
    required this.id,
    required this.vehicleId,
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

  factory CarSpecsDto.fromJson(Map<String, dynamic> json) => _$CarSpecsDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CarSpecsDtoToJson(this);

  factory CarSpecsDto.fromEntity(CarSpecs e) => CarSpecsDto(
    id: e.id,
    vehicleId: e.vehicleId,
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
    id: id,
    vehicleId: vehicleId,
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
