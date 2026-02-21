// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileDto _$ProfileDtoFromJson(Map<String, dynamic> json) => ProfileDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  phoneNumber: json['phoneNumber'] as String,
  phoneNumber2: json['phoneNumber2'] as String?,
  birthDate: DateTime.parse(json['birthDate'] as String),
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  sellerType: $enumDecode(_$SellerTypeEnumMap, json['sellerType']),
);

Map<String, dynamic> _$ProfileDtoToJson(ProfileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'phoneNumber2': instance.phoneNumber2,
      'birthDate': instance.birthDate.toIso8601String(),
      'gender': _$GenderEnumMap[instance.gender]!,
      'sellerType': _$SellerTypeEnumMap[instance.sellerType]!,
    };

const _$GenderEnumMap = {
  Gender.notSpecified: 'notSpecified',
  Gender.male: 'male',
  Gender.female: 'female',
};

const _$SellerTypeEnumMap = {
  SellerType.notSpecified: 'notSpecified',
  SellerType.owner: 'owner',
  SellerType.broker: 'broker',
  SellerType.agency: 'agency',
};
