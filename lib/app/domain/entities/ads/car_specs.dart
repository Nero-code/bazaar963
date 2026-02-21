import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:equatable/equatable.dart';

class CarSpecs extends Equatable {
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

  @override
  // TODO: implement props
  List<Object?> get props => [
    transmission.name,
    registrationType.name,
    carBodyType.name,
    driveSystem.name,
    isModified,
    modificationDescription,
    seatsCount,
    doorsCount,
    usageType.name,
  ];
}
