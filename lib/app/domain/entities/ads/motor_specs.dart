import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:equatable/equatable.dart';

class MotorSpecs extends Equatable {
  final bool isRegistered;
  final MotorBodyType motorBodyType;
  final MotorTransmission motorTransmission;
  final bool isModified;
  final String? modDescription;

  const MotorSpecs({
    required this.isRegistered,
    required this.motorBodyType,
    required this.motorTransmission,
    required this.isModified,
    required this.modDescription,
  });

  factory MotorSpecs.noSpecs() => const MotorSpecs(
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
