import 'package:bazaar963/app/data/dtos/vehicles/car_specs_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/city_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/manufacturer_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/motor_specs_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/truck_specs_dto.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_full.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vehicle_full_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class VehicleFullDto {
  final int? id;
  final CityDto? city;
  final ManufacturerDto? manufacturer;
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
  final CarSpecsDto? carSpecs;
  final TruckSpecsDto? truckSpecs;
  final MotorSpecsDto? motorSpecs;
  @JsonKey(name: 'isFavorite')
  final bool isFav;

  const VehicleFullDto({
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

  factory VehicleFullDto.fromJson(Map<String, dynamic> json) => _$VehicleFullDtoFromJson(json);
  Map<String, dynamic> toJson() => _$VehicleFullDtoToJson(this);

  factory VehicleFullDto.fromEntity(VehicleFull e) => VehicleFullDto(
    id: e.id,
    city: e.city != null ? CityDto.fromEntity(e.city!) : null,
    manufacturer: e.manufacturer != null ? ManufacturerDto.fromEntity(e.manufacturer!) : null,
    manufactureYear: e.manufactureYear,
    isUsed: e.isUsed,
    fuelType: e.fuelType,
    installment: e.installment,
    postDate: e.postDate,
    price: e.price,
    category: e.category,
    availability: e.availability,
    rentDuration: e.rentDuration,
    usedKilometers: e.usedKilometers,
    color: e.color,
    carSpecs: e.carSpecs != null ? CarSpecsDto.fromEntity(e.carSpecs!) : null,
    truckSpecs: e.truckSpecs != null ? TruckSpecsDto.fromEntity(e.truckSpecs!) : null,
    motorSpecs: e.motorSpecs != null ? MotorSpecsDto.fromEntity(e.motorSpecs!) : null,
    isFav: e.isFav,
  );
  VehicleFull toEntity() => VehicleFull(
    id: id,
    city: city?.toEntity(),
    manufacturer: manufacturer?.toEntity(),
    manufactureYear: manufactureYear,
    isUsed: isUsed,
    fuelType: fuelType,
    installment: installment,
    postDate: postDate,
    price: price,
    category: category,
    availability: availability,
    rentDuration: rentDuration,
    usedKilometers: usedKilometers,
    color: color,
    carSpecs: carSpecs?.toEntity(),
    truckSpecs: truckSpecs?.toEntity(),
    motorSpecs: motorSpecs?.toEntity(),
    isFav: isFav,
  );
}
