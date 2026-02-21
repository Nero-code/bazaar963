import 'package:bazaar963/app/domain/entities/extras/city.dart';
import 'package:bazaar963/app/domain/entities/extras/manufacturer.dart';

class Extra {
  final List<City> cities;
  final List<Manufacturer> manufacturers;
  final List<VehicleModel> models;

  bool get isEmpty => cities.isEmpty || models.isEmpty || manufacturers.isEmpty;

  const Extra({required this.cities, required this.models, required this.manufacturers});
}
