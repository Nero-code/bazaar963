import 'package:bazaar963/app/data/dtos/vehicles/city_dto.dart';
import 'package:bazaar963/app/data/dtos/vehicles/manufacturer_dto.dart';

class ExtraDto {
  final List<CityDto> cities;
  final List<ManufacturerDto> models;
  const ExtraDto({required this.cities, required this.models});
}
