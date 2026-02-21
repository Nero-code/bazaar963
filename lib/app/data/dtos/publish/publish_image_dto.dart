import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';

class PublishImageDto {
  final int id;
  final String url;

  const PublishImageDto({required this.id, required this.url});

  factory PublishImageDto.fromJson(Map<String, dynamic> json) =>
      PublishImageDto(id: json['id'] ?? 0, url: json['imageUrl']);
  Map<String, dynamic> toJson() => {'id': id, 'imageUrl': url};

  factory PublishImageDto.fromEntity(PublishImage e) => PublishImageDto(id: e.id, url: e.url);
  PublishImage toEntity() => PublishImage(id: id, url: url);
}
