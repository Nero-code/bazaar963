import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:equatable/equatable.dart';

class TruckSpecs extends Equatable {
  final int axisCount;
  final double backstorageLength;
  final double backstorageHeight;
  final TrucksUsageType trucksUsageType;
  final TruckBodyType truckBodyType;

  const TruckSpecs({
    required this.axisCount,
    required this.backstorageLength,
    required this.backstorageHeight,
    required this.trucksUsageType,
    required this.truckBodyType,
  });

  factory TruckSpecs.noSpecs() => const TruckSpecs(
    axisCount: 0,
    backstorageLength: 0,
    backstorageHeight: 0,
    trucksUsageType: TrucksUsageType.notSpecified,
    truckBodyType: TruckBodyType.notSpecified,
  );

  TruckSpecs copyWith({
    int? axisCount,
    double? backstorageLength,
    double? backstorageHeight,
    TrucksUsageType? trucksUsageType,
    TruckBodyType? truckBodyType,
  }) {
    return TruckSpecs(
      axisCount: axisCount ?? this.axisCount,
      backstorageLength: backstorageLength ?? this.backstorageLength,
      backstorageHeight: backstorageHeight ?? this.backstorageHeight,
      trucksUsageType: trucksUsageType ?? this.trucksUsageType,
      truckBodyType: truckBodyType ?? this.truckBodyType,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
    axisCount,
    backstorageLength,
    backstorageHeight,
    trucksUsageType.name,
    truckBodyType.name,
  ];
}
