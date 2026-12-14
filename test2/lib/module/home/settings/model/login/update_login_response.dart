import 'package:json_annotation/json_annotation.dart';

part 'update_login_response.g.dart';

@JsonSerializable()
class UpdateLoginResponse {
  final String access_token;
  final String refresh_token;
  final String token_type;
  final String login;

  UpdateLoginResponse({required this.access_token, required this.login, required this.refresh_token, required this.token_type });

  factory UpdateLoginResponse.fromJson(Map<String, dynamic> json) => _$UpdateLoginResponseFromJson(json);
}