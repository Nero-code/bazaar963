import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_dto.g.dart';

@JsonSerializable()
class ProfileDto {
  final int id;
  final String name;
  final String phoneNumber;
  final String? phoneNumber2;
  final DateTime birthDate;
  final Gender gender;
  final SellerType sellerType;

  ProfileDto({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.phoneNumber2,
    required this.birthDate,
    required this.gender,
    required this.sellerType,
  });

  factory ProfileDto.fromJson(Map<String, dynamic> json) => _$ProfileDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileDtoToJson(this);

  factory ProfileDto.fromEntity(Profile p) => ProfileDto(
    id: p.id,
    name: p.name,
    phoneNumber: p.phoneNumber,
    phoneNumber2: p.phoneNumber2,
    birthDate: p.birthDate,
    gender: p.gender,
    sellerType: p.sellerType,
  );

  Profile toEntity() => Profile(
    id: id,
    name: name,
    phoneNumber: phoneNumber,
    phoneNumber2: phoneNumber2,
    birthDate: birthDate,
    gender: gender,
    sellerType: sellerType,
  );
}
