import 'package:bazaar963/app/domain/entities/extras/city.dart';
import 'package:bazaar963/app/domain/entities/extras/manufacturer.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';

class VehicleAd {
  final int id;
  final bool isFavorite;
  final City city;
  final VehicleModel manModel;
  final int manufactureYear;
  final String thumbnail;
  final FuelType fuelType;
  final bool installment;
  final int price;
  final int views;
  final Category category;
  final String slug;

  const VehicleAd({
    required this.id,
    required this.isFavorite,
    required this.city,
    required this.manModel,
    required this.manufactureYear,
    required this.thumbnail,
    required this.fuelType,
    required this.installment,
    required this.price,
    required this.views,
    required this.category,
    required this.slug,
  });

  VehicleAd copyWith({
    int? id,
    bool? isFavorite,
    City? city,
    VehicleModel? manModel,
    int? manufactureYear,
    String? thumbnail,
    FuelType? fuelType,
    bool? installment,
    int? price,
    int? views,
    Category? category,
    String? slug,
  }) {
    return VehicleAd(
      id: id ?? this.id,
      isFavorite: isFavorite ?? this.isFavorite,
      city: city ?? this.city,
      manModel: manModel ?? this.manModel,
      manufactureYear: manufactureYear ?? this.manufactureYear,
      thumbnail: thumbnail ?? this.thumbnail,
      fuelType: fuelType ?? this.fuelType,
      installment: installment ?? this.installment,
      price: price ?? this.price,
      views: views ?? this.views,
      category: category ?? this.category,
      slug: slug ?? this.slug,
    );
  }
}
