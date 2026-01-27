import 'package:bazaar963/app/domain/entities/vehicles/city.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'city_dto.g.dart';

@JsonSerializable()
class CityDto {
  final int id;
  final String? arabicName;
  final String? englishName;
  const CityDto({required this.id, required this.arabicName, required this.englishName});

  factory CityDto.fromJson(Map<String, dynamic> json) => _$CityDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CityDtoToJson(this);

  factory CityDto.fromEntity(City e) => CityDto(id: e.id, arabicName: e.arabicName, englishName: e.englishName);
  City toEntity() => City(id: id, arabicName: arabicName, englishName: englishName);
}
