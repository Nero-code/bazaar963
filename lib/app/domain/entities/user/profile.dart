import 'package:bazaar963/app/domain/enums/enums.dart';

class Profile {
  final String id;
  final String name;
  final DateTime birthDate;
  final Gender gender;

  const Profile({required this.id, required this.name, required this.birthDate, required this.gender});
}
