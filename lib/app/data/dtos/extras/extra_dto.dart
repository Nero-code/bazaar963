import 'package:bazaar963/app/data/dtos/extras/city_dto.dart';
import 'package:bazaar963/app/data/dtos/extras/manufacturer_dto.dart';
import 'package:bazaar963/app/data/dtos/extras/vehicle_model_dto.dart';

class ExtraDto {
  final List<CityDto> cities;
  final List<ManufacturerDto> manufacturers;
  final List<VehicleModelDto> models;
  const ExtraDto({required this.cities, required this.models, required this.manufacturers});
}
