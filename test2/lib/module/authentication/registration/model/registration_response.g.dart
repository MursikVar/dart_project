// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegistrationResponse _$RegistrationResponseFromJson(
  Map<String, dynamic> json,
) => RegistrationResponse(
  access_token: json['access_token'] as String,
  refresh_token: json['refresh_token'] as String,
  token_type: json['token_type'] as String?,
);

Map<String, dynamic> _$RegistrationResponseToJson(
  RegistrationResponse instance,
) => <String, dynamic>{
  'access_token': instance.access_token,
  'refresh_token': instance.refresh_token,
  'token_type': instance.token_type,
};
