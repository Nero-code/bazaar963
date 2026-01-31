import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'car_specs_filter.g.dart';

@JsonSerializable()
class CarSpecsFilter {
  final Transmission? transmission;
  final RegistrationType? registrationType;
  final CarBodyType? carBodyType;
  final DriveSystem? driveSystem;
  final bool? isModified;
  final String? modificationDescription;
  final int? seatsCount;
  final int? doorsCount;
  final UsageType? usageType;
  const CarSpecsFilter({
    this.transmission,
    this.registrationType,
    this.carBodyType,
    this.driveSystem,
    this.isModified,
    this.modificationDescription,
    this.seatsCount,
    this.doorsCount,
    this.usageType,
  });

  factory CarSpecsFilter.fromJson(Map<String, dynamic> json) => _$CarSpecsFilterFromJson(json);
  Map<String, dynamic> toJson() => _$CarSpecsFilterToJson(this);

  CarSpecsFilter copyWith({
    Transmission? transmission,
    RegistrationType? registrationType,
    CarBodyType? carBodyType,
    DriveSystem? driveSystem,
    bool? isModified,
    String? modificationDescription,
    int? seatsCount,
    int? doorsCount,
    UsageType? usageType,
  }) => CarSpecsFilter(
    transmission: transmission ?? this.transmission,
    registrationType: registrationType ?? this.registrationType,
    carBodyType: carBodyType ?? this.carBodyType,
    driveSystem: driveSystem ?? this.driveSystem,
    isModified: isModified ?? this.isModified,
    modificationDescription: modificationDescription ?? this.modificationDescription,
    seatsCount: seatsCount ?? this.seatsCount,
    doorsCount: doorsCount ?? this.doorsCount,
    usageType: usageType ?? this.usageType,
  );
}
