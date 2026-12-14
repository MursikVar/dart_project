import 'package:json_annotation/json_annotation.dart';

part 'login.g.dart';

@JsonSerializable()
class Login {
  final String login;
  final String password;

  Login({required this.login, required this.password});

  Map<String, dynamic> toJson() => _$LoginToJson(this);
}


