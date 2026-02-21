// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CityDto _$CityDtoFromJson(Map<String, dynamic> json) => CityDto(
  id: (json['id'] as num).toInt(),
  arabicName: json['arabicName'] as String?,
  englishName: json['englishName'] as String?,
);

Map<String, dynamic> _$CityDtoToJson(CityDto instance) => <String, dynamic>{
  'id': instance.id,
  'arabicName': instance.arabicName,
  'englishName': instance.englishName,
};
