import 'package:bazaar963/app/data/dtos/extras/city_dto.dart';
import 'package:bazaar963/app/data/dtos/extras/vehicle_model_dto.dart';
import 'package:bazaar963/app/domain/entities/ads/vehicle_ad.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:flutter/foundation.dart' as f;
import 'package:json_annotation/json_annotation.dart';

part 'vehicle_ad_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class VehicleAdDto {
  final int id;
  final bool isFavorite;
  final CityDto city;
  @JsonKey(name: 'vehicleModel')
  final VehicleModelDto model;
  final int manufactureYear;
  final String thumbnail;
  final FuelType fuelType;
  final bool installment;
  final int price;
  final int viewsCount;
  final Category category;
  final String slug;

  const VehicleAdDto({
    required this.id,
    required this.isFavorite,
    required this.city,
    required this.model,
    required this.manufactureYear,
    required this.thumbnail,
    required this.fuelType,
    required this.installment,
    required this.price,
    required this.viewsCount,
    required this.category,
    required this.slug,
  });

  factory VehicleAdDto.fromJson(Map<String, dynamic> json) {
    if (f.kDebugMode) {
      for (var i in json.entries) {
        print('${i.key}: ${i.value.runtimeType}');
      }
    }
    return _$VehicleAdDtoFromJson(json);
  }
  Map<String, dynamic> toJson() => _$VehicleAdDtoToJson(this);

  factory VehicleAdDto.fromEntity(VehicleAd e) => VehicleAdDto(
    id: e.id,
    isFavorite: e.isFavorite,
    city: CityDto.fromEntity(e.city),
    model: VehicleModelDto.fromEntity(e.manModel),
    manufactureYear: e.manufactureYear,
    thumbnail: e.thumbnail,
    fuelType: e.fuelType,
    installment: e.installment,
    price: e.price,
    viewsCount: e.views,
    category: e.category,
    slug: e.slug,
  );
  VehicleAd toEntity() => VehicleAd(
    id: id,
    isFavorite: isFavorite,
    city: city.toEntity(),
    manModel: model.toEntity(),
    manufactureYear: manufactureYear,
    thumbnail: thumbnail,
    fuelType: fuelType,
    installment: installment,
    price: price,
    views: viewsCount,
    category: category,
    slug: slug,
  );
}
