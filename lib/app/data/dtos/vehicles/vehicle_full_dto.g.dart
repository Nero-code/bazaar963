// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_full_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleFullDto _$VehicleFullDtoFromJson(
  Map<String, dynamic> json,
) => VehicleFullDto(
  id: (json['id'] as num?)?.toInt(),
  city: json['city'] == null
      ? null
      : CityDto.fromJson(json['city'] as Map<String, dynamic>),
  model: json['vehicleModel'] == null
      ? null
      : VehicleModelDto.fromJson(json['vehicleModel'] as Map<String, dynamic>),
  manufactureYear: (json['manufactureYear'] as num).toInt(),
  isUsed: json['isUsed'] as bool,
  fuelType: $enumDecode(_$FuelTypeEnumMap, json['fuelType']),
  installment: json['installment'] as bool,
  postDate: DateTime.parse(json['postDate'] as String),
  price: (json['price'] as num).toDouble(),
  viewsCount: (json['viewsCount'] as num).toInt(),
  category: $enumDecode(_$CategoryEnumMap, json['category']),
  usedKilometers: (json['usedKilometers'] as num).toDouble(),
  slug: json['slug'] as String,
  color: json['color'] as String,
  name: json['name'] as String,
  phoneNumber: json['phoneNumber'] as String,
  description: json['description'] as String,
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
  gallery: (json['gallery'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$VehicleFullDtoToJson(VehicleFullDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'city': instance.city?.toJson(),
      'vehicleModel': instance.model?.toJson(),
      'manufactureYear': instance.manufactureYear,
      'isUsed': instance.isUsed,
      'fuelType': _$FuelTypeEnumMap[instance.fuelType]!,
      'installment': instance.installment,
      'postDate': instance.postDate.toIso8601String(),
      'price': instance.price,
      'viewsCount': instance.viewsCount,
      'category': _$CategoryEnumMap[instance.category]!,
      'usedKilometers': instance.usedKilometers,
      'slug': instance.slug,
      'color': instance.color,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'description': instance.description,
      'carSpecs': instance.carSpecs?.toJson(),
      'truckSpecs': instance.truckSpecs?.toJson(),
      'motorSpecs': instance.motorSpecs?.toJson(),
      'isFavorite': instance.isFav,
      'gallery': instance.gallery,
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
