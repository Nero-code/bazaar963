import 'package:bazaar963/app/data/dtos/package_dto.dart';
import 'package:bazaar963/app/data/dtos/profile/profile_dto.dart';
import 'package:bazaar963/app/services/dio_client_helper.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:logger/logger.dart';

abstract class AccountRemoteSource {
  Future<ProfileDto> getProfile();
  Future<int> createProfile(ProfileDto profileDto);
  Future<void> updateProfile(ProfileDto profileDto);

  Future<PackageDto> getMyPackage();
}

class AccountRemoteSourceImpl implements AccountRemoteSource {
  final DioClientHelper client;
  final Logger logger;

  const AccountRemoteSourceImpl({required this.client, required this.logger});

  @override
  Future<ProfileDto> getProfile() {
    return client.getHandler(ApiRoutes.profile, ProfileDto.fromJson);
  }

  @override
  Future<int> createProfile(ProfileDto profileDto) async {
    final res = await client.postHandler(ApiRoutes.profile, profileDto.toJson(), fromJson: (json) => json['id'] as int);
    return res!;
  }

  @override
  Future<void> updateProfile(ProfileDto profileDto) {
    return client.putHandler(ApiRoutes.profile, profileDto.toJson());
  }

  @override
  Future<PackageDto> getMyPackage() => client.getHandler(ApiRoutes.myPackages, PackageDto.fromJson);
}
