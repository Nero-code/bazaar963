import 'package:bazaar963/app/domain/enums/enums.dart';

class Profile {
  final String id;
  final String name;
  final DateTime birthDate;
  final Gender gender;

  const Profile({required this.id, required this.name, required this.birthDate, required this.gender});

  factory Profile.create() => Profile(id: 'new', name: '', birthDate: DateTime.now(), gender: Gender.other);

  Profile copyWith({String? id, String? name, DateTime? birthDate, Gender? gender}) => Profile(
    id: id ?? this.id,
    name: name ?? this.name,
    birthDate: birthDate ?? this.birthDate,
    gender: gender ?? this.gender,
  );
}
