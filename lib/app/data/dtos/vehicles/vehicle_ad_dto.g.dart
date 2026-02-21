// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_ad_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleAdDto _$VehicleAdDtoFromJson(Map<String, dynamic> json) => VehicleAdDto(
  id: (json['id'] as num).toInt(),
  isFavorite: json['isFavorite'] as bool,
  city: CityDto.fromJson(json['city'] as Map<String, dynamic>),
  model: VehicleModelDto.fromJson(json['vehicleModel'] as Map<String, dynamic>),
  manufactureYear: (json['manufactureYear'] as num).toInt(),
  thumbnail: json['thumbnail'] as String,
  fuelType: $enumDecode(_$FuelTypeEnumMap, json['fuelType']),
  installment: json['installment'] as bool,
  price: (json['price'] as num).toInt(),
  viewsCount: (json['viewsCount'] as num).toInt(),
  category: $enumDecode(_$CategoryEnumMap, json['category']),
  slug: json['slug'] as String,
);

Map<String, dynamic> _$VehicleAdDtoToJson(VehicleAdDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'isFavorite': instance.isFavorite,
      'city': instance.city.toJson(),
      'vehicleModel': instance.model.toJson(),
      'manufactureYear': instance.manufactureYear,
      'thumbnail': instance.thumbnail,
      'fuelType': _$FuelTypeEnumMap[instance.fuelType]!,
      'installment': instance.installment,
      'price': instance.price,
      'viewsCount': instance.viewsCount,
      'category': _$CategoryEnumMap[instance.category]!,
      'slug': instance.slug,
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
