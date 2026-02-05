// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_full_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleFullDto _$VehicleFullDtoFromJson(Map<String, dynamic> json) =>
    VehicleFullDto(
      id: (json['id'] as num?)?.toInt(),
      city: json['city'] == null
          ? null
          : CityDto.fromJson(json['city'] as Map<String, dynamic>),
      manufacturer: json['manufacturer'] == null
          ? null
          : ManufacturerDto.fromJson(
              json['manufacturer'] as Map<String, dynamic>,
            ),
      manufactureYear: (json['manufactureYear'] as num).toInt(),
      isUsed: json['isUsed'] as bool,
      fuelType: $enumDecode(_$FuelTypeEnumMap, json['fuelType']),
      installment: json['installment'] as bool,
      postDate: DateTime.parse(json['postDate'] as String),
      price: (json['price'] as num).toDouble(),
      category: $enumDecode(_$CategoryEnumMap, json['category']),
      availability: $enumDecode(_$AvailabilityEnumMap, json['availability']),
      rentDuration: $enumDecode(_$RentDurationEnumMap, json['rentDuration']),
      usedKilometers: (json['usedKilometers'] as num).toDouble(),
      color: json['color'] as String,
      carSpecs: json['carSpecs'] == null
          ? null
          : CarSpecsDto.fromJson(json['carSpecs'] as Map<String, dynamic>),
      truckSpecs: json['truckSpecs'] == null
          ? null
          : TruckSpecsDto.fromJson(json['truckSpecs'] as Map<String, dynamic>),
      motorSpecs: json['motorSpecs'] == null
          ? null
          : MotorSpecsDto.fromJson(json['motorSpecs'] as Map<String, dynamic>),
      isFav: json['isFavorite'] as bool,
    );

Map<String, dynamic> _$VehicleFullDtoToJson(VehicleFullDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'city': instance.city?.toJson(),
      'manufacturer': instance.manufacturer?.toJson(),
      'manufactureYear': instance.manufactureYear,
      'isUsed': instance.isUsed,
      'fuelType': _$FuelTypeEnumMap[instance.fuelType]!,
      'installment': instance.installment,
      'postDate': instance.postDate.toIso8601String(),
      'price': instance.price,
      'category': _$CategoryEnumMap[instance.category]!,
      'availability': _$AvailabilityEnumMap[instance.availability]!,
      'rentDuration': _$RentDurationEnumMap[instance.rentDuration]!,
      'usedKilometers': instance.usedKilometers,
      'color': instance.color,
      'carSpecs': instance.carSpecs?.toJson(),
      'truckSpecs': instance.truckSpecs?.toJson(),
      'motorSpecs': instance.motorSpecs?.toJson(),
      'isFavorite': instance.isFav,
    };

const _$FuelTypeEnumMap = {
  FuelType.notSpecified: 'notSpecified',
  FuelType.diesel: 'diesel',
  FuelType.gasoline: 'gasoline',
  FuelType.electric: 'electric',
  FuelType.hybrid: 'hybrid',
};

const _$CategoryEnumMap = {
  Category.notSpecified: 'notSpecified',
  Category.passenger: 'passenger',
  Category.motorcycles: 'motorcycles',
  Category.trucks: 'trucks',
};

const _$AvailabilityEnumMap = {
  Availability.notSpecified: 'notSpecified',
  Availability.rent: 'rent',
  Availability.sale: 'sale',
  Availability.sold: 'sold',
  Availability.closed: 'closed',
};

const _$RentDurationEnumMap = {
  RentDuration.notSpecified: 'notSpecified',
  RentDuration.daily: 'daily',
  RentDuration.monthly: 'monthly',
  RentDuration.weekly: 'weekly',
  RentDuration.yearly: 'yearly',
};
