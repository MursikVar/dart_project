import 'package:json_annotation/json_annotation.dart';

part 'registration.g.dart';

@JsonSerializable()
class Registration {
  final String login;
  final String password;
  final String user_name;

  Registration({
    required this.login,
    required this.password,
    required this.user_name,
  });

  Map<String, dynamic> toJson() => _$RegistrationToJson(this);
}
