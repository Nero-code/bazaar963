import 'package:bazaar963/app/domain/enums/enums.dart';

class CarSpecs {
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
  const CarSpecs({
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

  factory CarSpecs.noSpecs() => const CarSpecs(
    id: 0,
    vehicleId: 0,
    transmission: Transmission.notSpecified,
    registrationType: RegistrationType.notSpecified,
    carBodyType: CarBodyType.notSpecified,
    driveSystem: DriveSystem.notSpecified,
    isModified: false,
    modificationDescription: '',
    seatsCount: 0,
    doorsCount: 0,
    usageType: UsageType.notSpecified,
  );

  CarSpecs copyWith({
    int? id,
    int? vehicleId,
    Transmission? transmission,
    RegistrationType? registrationType,
    CarBodyType? carBodyType,
    DriveSystem? driveSystem,
    bool? isModified,
    String? modificationDescription,
    int? seatsCount,
    int? doorsCount,
    UsageType? usageType,
  }) {
    return CarSpecs(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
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
}
