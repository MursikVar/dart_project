import 'package:json_annotation/json_annotation.dart';

part 'login_user.g.dart';

@JsonSerializable()
class LoginUser {
  final String login;
  final String password;

  LoginUser({required this.login, required this.password});

  Map<String, dynamic> toJson() => _$LoginUserToJson(this);
}