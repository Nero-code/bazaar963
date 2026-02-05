import 'package:bazaar963/app/domain/enums/enums.dart';

class Profile {
  final int id;
  final String name;
  final String phoneNumber;
  final DateTime birthDate;
  final Gender gender;
  final SellerType sellerType;

  factory Profile.create() => Profile(
    id: 0,
    name: '',
    phoneNumber: '',
    birthDate: DateTime.now(),
    gender: Gender.notSpecified,
    sellerType: .notSpecified,
  );

  const Profile({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.birthDate,
    required this.gender,
    required this.sellerType,
  });

  Profile copyWith({
    int? id,
    String? name,
    String? phoneNumber,
    DateTime? birthDate,
    Gender? gender,
    SellerType? sellerType,
  }) => Profile(
    id: id ?? this.id,
    name: name ?? this.name,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    birthDate: birthDate ?? this.birthDate,
    gender: gender ?? this.gender,
    sellerType: sellerType ?? this.sellerType,
  );
}
