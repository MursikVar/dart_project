import 'package:json_annotation/json_annotation.dart';

part 'registration_response.g.dart';

@JsonSerializable()
class RegistrationResponse {
  final String access_token;
  final String refresh_token;
  final String? token_type;

  RegistrationResponse({
    required this.access_token,
    required this.refresh_token,
    this.token_type,
  });

  factory RegistrationResponse.fromJson(Map<String, dynamic> json) =>
      _$RegistrationResponseFromJson(json);
}
