import 'package:bazaar963/app/domain/entities/user/profile.dart';
import 'package:bazaar963/app/domain/enums/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_dto.g.dart';

@JsonSerializable()
class ProfileDto {
  final String id;
  final String name;
  final DateTime birthDate;
  final Gender gender;

  const ProfileDto({required this.id, required this.name, required this.birthDate, required this.gender});

  factory ProfileDto.fromJson(Map<String, dynamic> json) => _$ProfileDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileDtoToJson(this);

  factory ProfileDto.fromEntity(Profile p) =>
      ProfileDto(id: p.id, name: p.name, birthDate: p.birthDate, gender: p.gender);
  Profile toEntity() => Profile(id: id, name: name, birthDate: birthDate, gender: gender);
}
