import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'truck_specs_filter.g.dart';

@JsonSerializable()
class TruckSpecsFilter {
  final int? axisCount;
  final double? backstorageLength;
  final double? backstorageHeight;
  final TrucksUsageType? trucksUsageType;
  final TruckBodyType? truckBodyType;

  const TruckSpecsFilter({
    this.axisCount,
    this.backstorageLength,
    this.backstorageHeight,
    this.trucksUsageType,
    this.truckBodyType,
  });

  factory TruckSpecsFilter.fromJson(Map<String, dynamic> json) => _$TruckSpecsFilterFromJson(json);
  Map<String, dynamic> toJson() => _$TruckSpecsFilterToJson(this);

  TruckSpecsFilter copyWith({
    int? axisCount,
    double? backstorageLength,
    double? backstorageHeight,
    TrucksUsageType? trucksUsageType,
    TruckBodyType? truckBodyType,
  }) => TruckSpecsFilter(
    axisCount: axisCount ?? this.axisCount,
    backstorageLength: backstorageLength ?? this.backstorageLength,
    backstorageHeight: backstorageHeight ?? this.backstorageHeight,
    trucksUsageType: trucksUsageType ?? this.trucksUsageType,
    truckBodyType: truckBodyType ?? this.truckBodyType,
  );
}
