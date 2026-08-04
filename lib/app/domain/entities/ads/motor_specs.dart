import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class MotorSpecs extends Equatable {
  bool isRegistered;
  final MotorBodyType motorBodyType;
  final MotorTransmission motorTransmission;
  bool isModified;
  final String? modDescription;

  MotorSpecs({
    required this.isRegistered,
    required this.motorBodyType,
    required this.motorTransmission,
    required this.isModified,
    required this.modDescription,
  });

  factory MotorSpecs.noSpecs() => MotorSpecs(
    isRegistered: false,
    motorBodyType: MotorBodyType.notSpecified,
    motorTransmission: MotorTransmission.notSpecified,
    isModified: false,
    modDescription: null,
  );

  MotorSpecs copyWith({
    bool? isRegistered,
    MotorBodyType? motorBodyType,
    MotorTransmission? motorTransmission,
    bool? isModified,
    String? modDescription,
  }) {
    return MotorSpecs(
      isRegistered: isRegistered ?? this.isRegistered,
      motorBodyType: motorBodyType ?? this.motorBodyType,
      motorTransmission: motorTransmission ?? this.motorTransmission,
      isModified: isModified ?? this.isModified,
      modDescription: modDescription ?? this.modDescription,
    );
  }

  @override
  List<Object?> get props => [isRegistered, motorBodyType.name, motorTransmission.name, isModified, modDescription];
}
