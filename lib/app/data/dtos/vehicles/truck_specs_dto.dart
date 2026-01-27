import 'package:bazaar963/app/domain/entities/vehicles/truck_specs.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'truck_specs_dto.g.dart';

@JsonSerializable()
class TruckSpecsDto {
  final int axisCount;
  final double backstorageLength;
  final double backstorageHeight;
  final TrucksUsageType trucksUsageType;
  final TruckBodyType truckBodyType;

  const TruckSpecsDto({
    required this.axisCount,
    required this.backstorageLength,
    required this.backstorageHeight,
    required this.trucksUsageType,
    required this.truckBodyType,
  });

  factory TruckSpecsDto.fromJson(Map<String, dynamic> json) => _$TruckSpecsDtoFromJson(json);
  Map<String, dynamic> toJson() => _$TruckSpecsDtoToJson(this);

  factory TruckSpecsDto.fromEntity(TruckSpecs e) => TruckSpecsDto(
    axisCount: e.axisCount,
    backstorageLength: e.backstorageLength,
    backstorageHeight: e.backstorageHeight,
    trucksUsageType: e.trucksUsageType,
    truckBodyType: e.truckBodyType,
  );

  TruckSpecs toEntity() => TruckSpecs(
    axisCount: axisCount,
    backstorageLength: backstorageLength,
    backstorageHeight: backstorageHeight,
    trucksUsageType: trucksUsageType,
    truckBodyType: truckBodyType,
  );
}
