import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final String city;
  final String street;
  final String suite;
  final String zipcode;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.city,
    required this.street,
    required this.suite,
    required this.zipcode,
  });

  @override
  List<Object?> get props => [id, name, email];
}
