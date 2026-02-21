import 'package:equatable/equatable.dart';

class AdBanner extends Equatable {
  final String imageUrl;
  final String? link;
  const AdBanner({required this.imageUrl, required this.link});

  @override
  List<Object?> get props => [imageUrl, link];
}
