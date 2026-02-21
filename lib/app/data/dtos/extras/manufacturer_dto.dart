import 'package:bazaar963/app/domain/entities/extras/manufacturer.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

class ManufacturerDto {
  final int id;
  final String name;
  final List<Category> categories;
  const ManufacturerDto({required this.id, required this.name, required this.categories});

  factory ManufacturerDto.fromJson(Map<String, dynamic> json) => ManufacturerDto(
    id: json['id'],
    name: json['name'],
    categories: (json['supportedCategories'] as List)
        .map((e) => Category.values.firstWhere((el) => el.name == e, orElse: () => Category.notSpecified))
        .toList(),
  );
  Map<String, dynamic> toJson() => {'id': id, 'name': name};

  factory ManufacturerDto.fromEntity(Manufacturer e) =>
      ManufacturerDto(id: e.id, name: e.name, categories: e.categories);
  Manufacturer toEntity() => Manufacturer(id: id, name: name, categories: categories);
}
