import 'package:bazaar963/app/domain/entities/banner.dart';

class BannerDto {
  final String imageUrl;
  final String? link;
  const BannerDto({required this.imageUrl, required this.link});

  factory BannerDto.fromJson(Map<String, dynamic> json) => BannerDto(imageUrl: json['imageUrl'], link: json['link']);
  Map<String, dynamic> toJson() => {'imageUrl': imageUrl, 'link': link};

  factory BannerDto.fromEntity(AdBanner b) => BannerDto(imageUrl: b.imageUrl, link: b.link);
  AdBanner toEntity() => AdBanner(imageUrl: imageUrl, link: link);
}
