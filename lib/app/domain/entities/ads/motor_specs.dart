import 'package:bazaar963/app/domain/enums/enums.dart';

class MotorSpecs {
  final Suspension suspension;
  final bool isRegistered;
  final String color;
  final MotorBodyType motorBodyType;
  final MotorTransmission motorTransmission;
  final bool isModified;
  final String? modDescription;

  const MotorSpecs({
    required this.suspension,
    required this.isRegistered,
    required this.color,
    required this.motorBodyType,
    required this.motorTransmission,
    required this.isModified,
    required this.modDescription,
  });

  factory MotorSpecs.noSpecs() => const MotorSpecs(
    suspension: Suspension.notSpecified,
    isRegistered: false,
    color: '',
    motorBodyType: MotorBodyType.notSpecified,
    motorTransmission: MotorTransmission.notSpecified,
    isModified: false,
    modDescription: null,
  );

  MotorSpecs copyWith({
    Suspension? suspension,
    bool? isRegistered,
    String? color,
    MotorBodyType? motorBodyType,
    MotorTransmission? motorTransmission,
    bool? isModified,
    String? modDescription,
  }) {
    return MotorSpecs(
      suspension: suspension ?? this.suspension,
      isRegistered: isRegistered ?? this.isRegistered,
      color: color ?? this.color,
      motorBodyType: motorBodyType ?? this.motorBodyType,
      motorTransmission: motorTransmission ?? this.motorTransmission,
      isModified: isModified ?? this.isModified,
      modDescription: modDescription ?? this.modDescription,
    );
  }
}
