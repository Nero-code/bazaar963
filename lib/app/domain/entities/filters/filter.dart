import 'package:bazaar963/app/domain/entities/ads/city.dart';
import 'package:bazaar963/app/domain/entities/ads/manufacturer.dart';
import 'package:bazaar963/app/domain/entities/filters/car_specs_filter.dart';
import 'package:bazaar963/app/domain/entities/filters/motor_specs_filter.dart';
import 'package:bazaar963/app/domain/entities/filters/truck_specs_filter.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

class Filter {
  final String? searchQuery;
  final City? city;
  final ManufacturerModel? manufacturer;
  final bool? isUsed;
  final FuelType? fuelType;
  final (int, int)? priceRange;
  final Category? category;
  final Availability? availability;
  final double? usedKilometers;
  final CarSpecsFilter? carSpecs;
  final TruckSpecsFilter? truckSpecs;
  final MotorSpecsFilter? motorSpecs;
  final bool? isFav;
  const Filter({
    this.searchQuery,
    this.city,
    this.manufacturer,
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

  Map<String, dynamic> toJson() {
    final json = {
      'searchQuery': searchQuery,
      'city': city?.id,
      'manufacturer': manufacturer?.id,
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
    City? city,
    ManufacturerModel? manufacturer,
    bool? isUsed,
    FuelType? fuelType,
    (int, int)? priceRange,
    Category? category,
    Availability? availability,
    double? usedKilometers,
    CarSpecsFilter? carSpecs,
    TruckSpecsFilter? truckSpecs,
    MotorSpecsFilter? motorSpecs,
    bool? isFav,
  }) => Filter(
    searchQuery: searchQuery ?? this.searchQuery,
    city: city ?? this.city,
    manufacturer: manufacturer ?? this.manufacturer,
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
