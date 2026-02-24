import 'package:bazaar963/app/domain/entities/ads/car_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/motor_specs.dart';
import 'package:bazaar963/app/domain/entities/ads/truck_specs.dart';
import 'package:bazaar963/app/domain/entities/extras/city.dart';
import 'package:bazaar963/app/domain/entities/extras/manufacturer.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:equatable/equatable.dart';

class VehicleFull extends Equatable {
  final int? id;
  final City? city;
  final VehicleModel? model;
  final int manufactureYear;
  final bool isUsed;
  final FuelType fuelType;
  final bool installment;
  final DateTime postDate;
  final double price;
  final int views;
  final Category category;
  final double usedKilometers;
  final String slug;
  final String color;
  final String name;
  final String phoneNumber;
  final String description;
  final CarSpecs? carSpecs;
  final TruckSpecs? truckSpecs;
  final MotorSpecs? motorSpecs;
  final bool isFav;
  final List<String> gallery;

  const VehicleFull({
    required this.id,
    required this.city,
    required this.model,
    required this.manufactureYear,
    required this.isUsed,
    required this.fuelType,
    required this.installment,
    required this.postDate,
    required this.price,
    required this.views,
    required this.category,
    required this.usedKilometers,
    required this.slug,
    required this.color,
    required this.name,
    required this.phoneNumber,
    required this.description,
    required this.carSpecs,
    required this.truckSpecs,
    required this.motorSpecs,
    required this.isFav,
    required this.gallery,
  });

  factory VehicleFull.empty() => VehicleFull(
    id: null,
    city: null,
    model: null,
    manufactureYear: DateTime.now().year,
    isUsed: false,
    fuelType: FuelType.notSpecified,
    installment: false,
    postDate: DateTime.now(),
    price: 0.0,
    views: 0,
    category: Category.passenger,
    usedKilometers: 0,
    slug: '',
    color: '',
    phoneNumber: '',
    description: '',
    name: '',
    isFav: false,
    carSpecs: CarSpecs.noSpecs(),
    truckSpecs: null,
    motorSpecs: null,
    gallery: [],
  );

  VehicleFull copyWith({
    int? id,
    City? city,
    VehicleModel? model,
    int? manufactureYear,
    bool? isUsed,
    FuelType? fuelType,
    bool? installment,
    DateTime? postDate,
    double? price,
    int? views,
    Category? category,
    Availability? availability,
    RentDuration? rentDuration,
    double? usedKilometers,

    String? color,
    String? name,
    String? phoneNumber,
    String? description,

    // SPECS
    CarSpecs? carSpecs,
    bool removeCarSpecs = false,
    TruckSpecs? truckSpecs,
    bool removeTruckSpecs = false,
    MotorSpecs? motorSpecs,
    bool removeMotorSpecs = false,

    bool? isFav,

    String? thumbnail,
    List<String>? gallery,
  }) {
    return VehicleFull(
      id: id ?? this.id,
      city: city ?? this.city,
      model: model ?? this.model,
      manufactureYear: manufactureYear ?? this.manufactureYear,
      isUsed: isUsed ?? this.isUsed,
      fuelType: fuelType ?? this.fuelType,
      installment: installment ?? this.installment,
      postDate: postDate ?? this.postDate,
      price: price ?? this.price,
      views: views ?? this.views,
      category: category ?? this.category,
      usedKilometers: usedKilometers ?? this.usedKilometers,
      color: color ?? this.color,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      description: description ?? this.description,
      isFav: isFav ?? this.isFav,
      carSpecs: removeCarSpecs ? null : carSpecs ?? this.carSpecs,
      truckSpecs: removeTruckSpecs ? null : truckSpecs ?? this.truckSpecs,
      motorSpecs: removeMotorSpecs ? null : motorSpecs ?? this.motorSpecs,
      gallery: gallery ?? this.gallery,
      slug: slug,
    );
  }

  @override
  List<Object?> get props => [
    id,
    city,
    model,
    manufactureYear,
    isUsed,
    fuelType,
    installment,
    postDate,
    price,
    category,
    usedKilometers,
    color,
    carSpecs,
    truckSpecs,
    motorSpecs,
    isFav,
  ];
}
