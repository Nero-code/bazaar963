import 'package:bazaar963/app/domain/entities/extras/manufacturer.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

class VehicleModelDto {
  final int id;
  final int manufacturerId;
  final String name;
  final Category category;
  const VehicleModelDto({required this.id, required this.manufacturerId, required this.name, required this.category});

  factory VehicleModelDto.fromJson(Map<String, dynamic> json) => VehicleModelDto(
    id: json['id'],
    manufacturerId: json['manufacturerId'],
    name: json['name'],
    category: enumDecode(json['category']),
  );
  Map<String, dynamic> toJson() => {
    'id': id,
    'manufacturerId': manufacturerId,
    'name': name,
    'category': category.name,
  };

  factory VehicleModelDto.fromEntity(VehicleModel e) =>
      VehicleModelDto(id: e.id, manufacturerId: e.manufacturerId, name: e.name, category: e.category);

  VehicleModel toEntity() => VehicleModel(id: id, manufacturerId: manufacturerId, name: name, category: category);
}

Category enumDecode(Object? source) {
  if (source == null) throw ArgumentError('enum value not available');
  return Category.values.firstWhere((c) => c.name == source, orElse: () => Category.notSpecified);
}
