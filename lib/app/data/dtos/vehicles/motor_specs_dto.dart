import 'package:bazaar963/app/domain/entities/ads/motor_specs.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:flutter/foundation.dart' as f;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'motor_specs_dto.g.dart';

@JsonSerializable()
class MotorSpecsDto {
  final bool isRegistered;
  @JsonKey(defaultValue: MotorBodyType.notSpecified)
  final MotorBodyType motorBodyType;
  @JsonKey(defaultValue: MotorTransmission.notSpecified)
  final MotorTransmission motorTransmission;
  final bool isModified;
  final String? modDescription;

  const MotorSpecsDto({
    required this.isRegistered,
    required this.motorBodyType,
    required this.motorTransmission,
    required this.isModified,
    required this.modDescription,
  });

  factory MotorSpecsDto.fromJson(Map<String, dynamic> json) {
    if (f.kDebugMode) {
      for (final entry in json.entries) {
        print(
          '${entry.key} ${entry.value.runtimeType}: ${keys.firstWhere((e) => e == entry.key, orElse: () => 'NOT FOUND')}',
        );
      }
    }
    return _$MotorSpecsDtoFromJson(json);
  }
  Map<String, dynamic> toJson() => _$MotorSpecsDtoToJson(this);

  factory MotorSpecsDto.fromEntity(MotorSpecs e) => MotorSpecsDto(
    isRegistered: e.isRegistered,
    motorBodyType: e.motorBodyType,
    motorTransmission: e.motorTransmission,
    isModified: e.isModified,
    modDescription: e.modDescription,
  );

  MotorSpecs toEntity() => MotorSpecs(
    isRegistered: isRegistered,
    motorBodyType: motorBodyType,
    motorTransmission: motorTransmission,
    isModified: isModified,
    modDescription: modDescription,
  );
}

final keys = [
  'suspension',
  'isRegistered',
  'color',
  'motorBodyType',
  'motorTransmission',
  'isModified',
  'modDescription',
];
