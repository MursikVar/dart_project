import 'package:json_annotation/json_annotation.dart';

part 'update_login.g.dart';

@JsonSerializable()
class UpdateLogin {
  final String access_token;
  final String new_login;

  UpdateLogin({required this.access_token, required this.new_login});

  Map<String, dynamic> toJson() => _$UpdateLoginToJson(this);
}