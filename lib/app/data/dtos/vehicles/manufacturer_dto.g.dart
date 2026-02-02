// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manufacturer_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ManufacturerDto _$ManufacturerDtoFromJson(Map<String, dynamic> json) =>
    ManufacturerDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      category: $enumDecode(_$CategoryEnumMap, json['category']),
    );

Map<String, dynamic> _$ManufacturerDtoToJson(ManufacturerDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': _$CategoryEnumMap[instance.category]!,
    };

const _$CategoryEnumMap = {
  Category.notSpecified: 'notSpecified',
  Category.passenger: 'passenger',
  Category.motorcycles: 'motorcycles',
  Category.trucks: 'trucks',
};
