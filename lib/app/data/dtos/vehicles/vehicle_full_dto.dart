import 'package:bazaar963/app/data/dtos/extras/city_dto.dart';
import 'package:bazaar963/app/data/dtos/extras/vehicle_model_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/car_specs_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/motor_specs_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/truck_specs_dto.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:flutter/foundation.dart' as f;
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vehicle_full_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class VehicleFullDto {
  final int? id;
  final CityDto? city;
  @JsonKey(name: 'vehicleModel')
  final VehicleModelDto? model;
  final int manufactureYear;
  final bool isUsed;
  final FuelType fuelType;
  final bool installment;
  final DateTime postDate;
  final double price;
  final int viewsCount;
  final Category category;
  final double usedKilometers;
  final String slug;
  final String color;
  final String name;
  final String phoneNumber;
  final String description;
  final CarSpecsDto? carSpecs;
  final TruckSpecsDto? truckSpecs;
  final MotorSpecsDto? motorSpecs;
  @JsonKey(name: 'isFavorite')
  final bool isFav;

  final List<String> gallery;

  const VehicleFullDto({
    required this.id,
    required this.city,
    required this.model,
    required this.manufactureYear,
    required this.isUsed,
    required this.fuelType,
    required this.installment,
    required this.postDate,
    required this.price,
    required this.viewsCount,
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

  factory VehicleFullDto.fromJson(Map<String, dynamic> json) {
    if (f.kDebugMode) {
      for (final entry in keys) {
        print(
          '$entry : ${json.entries.firstWhere((e) => e.key == entry, orElse: () => const MapEntry('NOT FOUND', 'NOT FOUND'))}',
        );
      }
    }
    return _$VehicleFullDtoFromJson(json);
  }
  Map<String, dynamic> toJson() => _$VehicleFullDtoToJson(this);

  factory VehicleFullDto.fromEntity(VehicleFull e) => VehicleFullDto(
    id: e.id,
    city: e.city != null ? CityDto.fromEntity(e.city!) : null,
    model: e.model != null ? VehicleModelDto.fromEntity(e.model!) : null,
    manufactureYear: e.manufactureYear,
    isUsed: e.isUsed,
    fuelType: e.fuelType,
    installment: e.installment,
    postDate: e.postDate,
    price: e.price,
    viewsCount: e.views,
    category: e.category,
    usedKilometers: e.usedKilometers,
    slug: e.slug,
    color: e.color,
    name: e.name,
    phoneNumber: e.phoneNumber,
    description: e.description,
    carSpecs: e.carSpecs != null ? CarSpecsDto.fromEntity(e.carSpecs!) : null,
    truckSpecs: e.truckSpecs != null ? TruckSpecsDto.fromEntity(e.truckSpecs!) : null,
    motorSpecs: e.motorSpecs != null ? MotorSpecsDto.fromEntity(e.motorSpecs!) : null,
    isFav: e.isFav,
    gallery: e.gallery,
  );
  VehicleFull toEntity() => VehicleFull(
    id: id,
    city: city?.toEntity(),
    model: model?.toEntity(),
    manufactureYear: manufactureYear,
    isUsed: isUsed,
    fuelType: fuelType,
    installment: installment,
    postDate: postDate,
    price: price,
    views: viewsCount,
    category: category,
    usedKilometers: usedKilometers,
    slug: slug,
    color: color,
    name: name,
    phoneNumber: phoneNumber,
    description: description,
    carSpecs: carSpecs?.toEntity(),
    truckSpecs: truckSpecs?.toEntity(),
    motorSpecs: motorSpecs?.toEntity(),
    isFav: isFav,
    gallery: gallery,
  );
}

final keys = const [
  'id',
  'city',
  'vehicleModel',
  'manufactureYear',
  'isUsed',
  'fuelType',
  'installment',
  'postDate',
  'price',
  'viewsCount',
  'category',
  'usedKilometers',
  'color',
  'name',
  'phoneNumber',
  'description',
  'carSpecs',
  'truckSpecs',
  'motorSpecs',
  'isFavorite',
  'gallery',
];
