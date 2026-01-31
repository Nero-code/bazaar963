import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'motor_specs_filter.g.dart';

@JsonSerializable()
class MotorSpecsFilter {
  final Suspension? suspension;
  final bool? isRegistered;
  final String? color;
  final MotorBodyType? motorBodyType;
  final MotorTransmission? motorTransmission;
  final bool? isModified;
  final String? modDescription;

  const MotorSpecsFilter({
    this.suspension,
    this.isRegistered,
    this.color,
    this.motorBodyType,
    this.motorTransmission,
    this.isModified,
    this.modDescription,
  });

  factory MotorSpecsFilter.fromJson(Map<String, dynamic> json) => _$MotorSpecsFilterFromJson(json);
  Map<String, dynamic> toJson() => _$MotorSpecsFilterToJson(this);

  MotorSpecsFilter copyWith({
    Suspension? suspension,
    bool? isRegistered,
    String? color,
    MotorBodyType? motorBodyType,
    MotorTransmission? motorTransmission,
    bool? isModified,
    String? modDescription,
  }) => MotorSpecsFilter(
    suspension: suspension ?? this.suspension,
    isRegistered: isRegistered ?? this.isRegistered,
    color: color ?? this.color,
    motorBodyType: motorBodyType ?? this.motorBodyType,
    motorTransmission: motorTransmission ?? this.motorTransmission,
    isModified: isModified ?? this.isModified,
    modDescription: modDescription ?? this.modDescription,
  );
}
