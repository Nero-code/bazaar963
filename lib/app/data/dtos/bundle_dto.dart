import 'package:bazaar963/app/domain/entities/bundle.dart';

class BundleDto {
  final int posts, stars;
  final String name;
  final double price;
  const BundleDto({required this.posts, required this.stars, required this.name, required this.price});

  factory BundleDto.fromJson(Map<String, dynamic> json) =>
      BundleDto(posts: json['adLimits'], stars: json['featuredLimit'], name: json['name'], price: json['price']);
  factory BundleDto.fromEntity(Bundle e) => BundleDto(posts: e.posts, stars: e.stars, name: e.name, price: e.price);
  Bundle toEntity() => Bundle(posts: posts, stars: stars, name: name, price: price);
}
