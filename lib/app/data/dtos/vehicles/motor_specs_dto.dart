import 'package:bazaar963/app/domain/entities/vehicles/motor_specs.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'motor_specs_dto.g.dart';

@JsonSerializable()
class MotorSpecsDto {
  final Suspension suspension;
  final bool isRegistered;
  final String color;
  final MotorBodyType motorBodyType;
  final MotorTransmission motorTransmission;
  final bool isModified;
  final String? modDescription;

  const MotorSpecsDto({
    required this.suspension,
    required this.isRegistered,
    required this.color,
    required this.motorBodyType,
    required this.motorTransmission,
    required this.isModified,
    required this.modDescription,
  });

  factory MotorSpecsDto.fromJson(Map<String, dynamic> json) => _$MotorSpecsDtoFromJson(json);
  Map<String, dynamic> toJson() => _$MotorSpecsDtoToJson(this);

  factory MotorSpecsDto.fromEntity(MotorSpecs e) => MotorSpecsDto(
    suspension: e.suspension,
    isRegistered: e.isRegistered,
    color: e.color,
    motorBodyType: e.motorBodyType,
    motorTransmission: e.motorTransmission,
    isModified: e.isModified,
    modDescription: e.modDescription,
  );

  MotorSpecs toEntity() => MotorSpecs(
    suspension: suspension,
    isRegistered: isRegistered,
    color: color,
    motorBodyType: motorBodyType,
    motorTransmission: motorTransmission,
    isModified: isModified,
    modDescription: modDescription,
  );
}
