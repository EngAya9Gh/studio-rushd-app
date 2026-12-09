import 'package:equatable/equatable.dart';

/// What `auth/register` takes. Only email and password are required.
class Registration extends Equatable {
  const Registration({
    required this.email,
    required this.password,
    this.name = '',
    this.phone = '',
    this.company = '',
  });

  final String email;
  final String password;
  final String name;

  /// 8 to 15 digits with an optional leading `+`.
  final String phone;
  final String company;

  @override
  List<Object?> get props => [email, password, name, phone, company];
}
