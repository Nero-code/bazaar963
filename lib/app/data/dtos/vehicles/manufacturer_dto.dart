import 'package:bazaar963/app/domain/entities/ads/manufacturer.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'manufacturer_dto.g.dart';

@JsonSerializable()
class ManufacturerDto {
  final int id;
  final String name;
  final Category category;
  const ManufacturerDto({required this.id, required this.name, required this.category});

  factory ManufacturerDto.fromJson(Map<String, dynamic> json) => _$ManufacturerDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ManufacturerDtoToJson(this);

  factory ManufacturerDto.fromEntity(ManufacturerModel e) =>
      ManufacturerDto(id: e.id, name: e.name, category: e.category);
  ManufacturerModel toEntity() => ManufacturerModel(id: id, name: name, category: category);
}
