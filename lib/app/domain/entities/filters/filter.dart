import 'package:bazaar963/app/domain/entities/filters/car_specs_filter.dart';
import 'package:bazaar963/app/domain/entities/filters/motor_specs_filter.dart';
import 'package:bazaar963/app/domain/entities/filters/truck_specs_filter.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

class Filter {
  final String? searchQuery;
  final int? cityId;
  final int? manufacturerId;
  final int? modelId;
  final bool? isUsed;
  final FuelType? fuelType;
  final (int?, int?)? priceRange;
  final Category? category;
  final Availability? availability;
  final double? usedKilometers;
  final CarSpecsFilter? carSpecs;
  final TruckSpecsFilter? truckSpecs;
  final MotorSpecsFilter? motorSpecs;
  final bool? isFav;

  factory Filter.fromJson(Map<String, dynamic> json) => Filter(
    searchQuery: json['searchQuery'],
    cityId: json['cityId'],
    manufacturerId: json['manufacturerId'],
    modelId: json['modelId'],
    isUsed: json['isUsed'],
    fuelType: json['fuelType'] != null ? FuelType.values.firstWhere((e) => e.name == json['fuelType']) : null,
    priceRange: (json['priceFrom'], json['priceTo']),
    category: json['category'] != null ? Category.values.firstWhere((e) => e.name == json['category']) : null,
    availability: json['availability'] != null
        ? Availability.values.firstWhere((e) => e.name == json['availability'])
        : null,
    usedKilometers: json['usedKilometers'],
    carSpecs: json['carSpecs'] != null ? CarSpecsFilter.fromJson(json['carSpecs']) : null,
    truckSpecs: json['truckSpecs'] != null ? TruckSpecsFilter.fromJson(json['truckSpecs']) : null,
    motorSpecs: json['motorSpecs'] != null ? MotorSpecsFilter.fromJson(json['motorSpecs']) : null,

    isFav: json['isFavorite'] == 'true',
  );

  const Filter({
    this.searchQuery,
    this.cityId,
    this.manufacturerId,
    this.modelId,
    this.isUsed,
    this.fuelType,
    this.priceRange,
    this.category,
    this.availability,
    this.usedKilometers,
    this.carSpecs,
    this.truckSpecs,
    this.motorSpecs,
    this.isFav,
  });

  Map<String, String> toJson() {
    final json = {
      'searchQuery': searchQuery,
      'cityId': cityId,
      'manufacturerId': manufacturerId,
      'modelId': modelId,
      'isUsed': isUsed,
      'fuelType': fuelType?.name,
      'priceFrom': priceRange?.$1,
      'priceTo': priceRange?.$2,
      'category': category?.name,
      'availability': availability?.name,
      'usedKilometers': usedKilometers,
      'isFavorite': isFav?.toString(),
      ...?carSpecs?.toJson(),
      ...?truckSpecs?.toJson(),
      ...?motorSpecs?.toJson(),
    }..removeWhere((key, value) => value == null);
    return json.map((key, value) => MapEntry(key, value.toString()));
  }

  Filter copyWith({
    String? searchQuery,
    int? cityId,
    int? manufacturerId,
    int? modelId,
    bool? isUsed,
    FuelType? fuelType,
    (int?, int?)? priceRange,
    Category? category,
    Availability? availability,
    double? usedKilometers,
    CarSpecsFilter? carSpecs,
    TruckSpecsFilter? truckSpecs,
    MotorSpecsFilter? motorSpecs,
    bool? isFav,
  }) => Filter(
    searchQuery: searchQuery ?? this.searchQuery,
    cityId: cityId ?? this.cityId,
    manufacturerId: manufacturerId ?? this.manufacturerId,
    modelId: modelId ?? this.modelId,
    isUsed: isUsed ?? this.isUsed,
    fuelType: fuelType ?? this.fuelType,
    priceRange: priceRange ?? this.priceRange,
    category: category ?? this.category,
    availability: availability ?? this.availability,
    usedKilometers: usedKilometers ?? this.usedKilometers,
    carSpecs: carSpecs ?? this.carSpecs,
    truckSpecs: truckSpecs ?? this.truckSpecs,
    motorSpecs: motorSpecs ?? this.motorSpecs,
    isFav: isFav ?? this.isFav,
  );
}
