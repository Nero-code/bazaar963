import 'package:bazaar963/app/domain/entities/ads/truck_specs.dart';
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
  final bool isRegistered;
  final double payload;

  const TruckSpecsDto({
    this.axisCount = 0,
    this.backstorageLength = 0,
    this.backstorageHeight = 0,
    this.trucksUsageType = TrucksUsageType.notSpecified,
    this.truckBodyType = TruckBodyType.notSpecified,
    this.isRegistered = false,
    this.payload = 0,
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
