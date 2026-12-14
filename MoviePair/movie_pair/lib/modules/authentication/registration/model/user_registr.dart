import 'package:json_annotation/json_annotation.dart';

part 'user_registr.g.dart';

@JsonSerializable()
class UserRegistr {
  final String login;
  final String password;
  final String username;

  UserRegistr({
    required this.login,
    required this.password,
    required this.username,
  });

  Map<String, dynamic> toJson() => _$UserRegistrToJson(this);
}
