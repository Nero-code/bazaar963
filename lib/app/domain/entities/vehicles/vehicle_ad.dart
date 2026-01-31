import 'package:bazaar963/app/domain/entities/vehicles/car_specs.dart';
import 'package:bazaar963/app/domain/entities/vehicles/city.dart';
import 'package:bazaar963/app/domain/entities/vehicles/manufacturer.dart';
import 'package:bazaar963/app/domain/entities/vehicles/motor_specs.dart';
import 'package:bazaar963/app/domain/entities/vehicles/truck_specs.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:equatable/equatable.dart';

class VehicleAd extends Equatable {
  final int? id;
  final City? city;
  final Manufacturer? manufacturer;
  final int manufactureYear;
  final bool isUsed;
  final FuelType fuelType;
  final bool installment;
  final DateTime postDate;
  final double price;
  final Category category;
  final Availability availability;
  final RentDuration rentDuration;
  final double usedKilometers;
  final String color;
  final CarSpecs? carSpecs;
  final TruckSpecs? truckSpecs;
  final MotorSpecs? motorSpecs;
  final bool isFav;

  const VehicleAd({
    required this.id,
    required this.city,
    required this.manufacturer,
    required this.manufactureYear,
    required this.isUsed,
    required this.fuelType,
    required this.installment,
    required this.postDate,
    required this.price,
    required this.category,
    required this.availability,
    required this.rentDuration,
    required this.usedKilometers,
    required this.color,
    required this.carSpecs,
    required this.truckSpecs,
    required this.motorSpecs,
    required this.isFav,
  });

  factory VehicleAd.empty() => VehicleAd(
    id: null,
    city: null,
    manufacturer: null,
    manufactureYear: DateTime.now().year,
    isUsed: false,
    fuelType: FuelType.notSpecified,
    installment: false,
    postDate: DateTime.now(),
    price: 0.0,
    category: Category.passenger,
    availability: Availability.notSpecified,
    rentDuration: RentDuration.notSpecified,
    usedKilometers: 0,
    color: '',
    carSpecs: CarSpecs.noSpecs(),
    truckSpecs: null,
    motorSpecs: null,
    isFav: false,
  );

  VehicleAd copyWith({
    int? id,
    City? city,
    Manufacturer? manufacturer,
    int? manufactureYear,
    bool? isUsed,
    FuelType? fuelType,
    bool? installment,
    DateTime? postDate,
    double? price,
    Category? category,
    Availability? availability,
    RentDuration? rentDuration,
    double? usedKilometers,
    String? color,
    CarSpecs? carSpecs,
    TruckSpecs? truckSpecs,
    MotorSpecs? motorSpecs,
    bool? isFav,
  }) {
    return VehicleAd(
      id: id ?? this.id,
      city: city ?? this.city,
      manufacturer: manufacturer ?? this.manufacturer,
      manufactureYear: manufactureYear ?? this.manufactureYear,
      isUsed: isUsed ?? this.isUsed,
      fuelType: fuelType ?? this.fuelType,
      installment: installment ?? this.installment,
      postDate: postDate ?? this.postDate,
      price: price ?? this.price,
      category: category ?? this.category,
      availability: availability ?? this.availability,
      rentDuration: rentDuration ?? this.rentDuration,
      usedKilometers: usedKilometers ?? this.usedKilometers,
      color: color ?? this.color,
      carSpecs: carSpecs ?? this.carSpecs,
      truckSpecs: truckSpecs ?? this.truckSpecs,
      motorSpecs: motorSpecs ?? this.motorSpecs,
      isFav: isFav ?? this.isFav,
    );
  }

  @override
  List<Object?> get props => [
    id,
    city,
    manufacturer,
    manufactureYear,
    isUsed,
    fuelType,
    installment,
    postDate,
    price,
    category,
    availability,
    rentDuration,
    usedKilometers,
    color,
    carSpecs,
    truckSpecs,
    motorSpecs,
    isFav,
  ];
}
