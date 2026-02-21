import 'package:bazaar963/app/domain/entities/package.dart';

class PackageDto {
  final int posts;
  final int stars;
  final DateTime expirationDate;
  const PackageDto({required this.posts, required this.stars, required this.expirationDate});

  factory PackageDto.fromJson(Map<String, dynamic> json) =>
      PackageDto(posts: json['adLimits'], stars: json['featuredLimit'], expirationDate: json['expirationDate']);
  Map<String, dynamic> toJson() => {'posts': posts, 'stars': stars, 'expirationDate': expirationDate.toIso8601String()};

  factory PackageDto.fromEntity(Package p) =>
      PackageDto(posts: p.posts, stars: p.stars, expirationDate: p.expirationDate);
  Package toEntity() => Package(posts: posts, stars: stars, expirationDate: expirationDate);
}
