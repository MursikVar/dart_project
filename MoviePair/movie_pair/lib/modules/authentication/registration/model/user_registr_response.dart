import 'package:json_annotation/json_annotation.dart';

part 'user_registr_response.g.dart';

@JsonSerializable()
class UserRegistrResponse {
   final String access_token;
  final String refresh_token;
  final String token_type;

  UserRegistrResponse({required this.access_token, required this.refresh_token, required this.token_type});

  factory UserRegistrResponse.fromJson(Map<String, dynamic> json) => _$UserRegistrResponseFromJson(json);
}


