import 'package:bazaar963/app/domain/enums/enums.dart';

class VehicleModel {
  final int id;
  final int manufacturerId;
  final String name;
  final Category category;
  const VehicleModel({required this.id, required this.manufacturerId, required this.name, required this.category});
}

class Manufacturer {
  final int id;
  final String name;
  final List<Category> categories;
  const Manufacturer({required this.id, required this.name, required this.categories});
}
