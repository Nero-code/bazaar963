import 'package:bazaar963/app/data/dtos/profile_dto.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:logger/logger.dart';

abstract class AccountRemoteSource {
  Future<ProfileDto> getProfile();
  Future<String> createProfile(ProfileDto profileDto);
  Future<void> updateProfile(ProfileDto profileDto);
}

class AccountRemoteSourceImpl implements AccountRemoteSource {
  final DioClientHelper client;
  final Logger logger;

  const AccountRemoteSourceImpl({required this.client, required this.logger});
  @override
  Future<String> createProfile(ProfileDto profileDto) async {
    final res = await client.postHandler(
      ApiRoutes.profile,
      profileDto.toJson(),
      fromJson: (json) => json['id'] as String,
    );
    return res!;
  }

  @override
  Future<ProfileDto> getProfile() {
    return client.getHandler(ApiRoutes.profile, ProfileDto.fromJson);
  }

  @override
  Future<void> updateProfile(ProfileDto profileDto) {
    return client.putHandler(ApiRoutes.profileEdit(profileDto.id), profileDto.toJson());
  }
}
