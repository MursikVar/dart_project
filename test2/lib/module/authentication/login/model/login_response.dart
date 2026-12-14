import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  final String access_token;
  final String refresh_token;
  final String token_type;

  LoginResponse({
    required this.access_token,
    required this.refresh_token,
    required this.token_type,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}