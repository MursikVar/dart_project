// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_registr_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRegistrResponse _$UserRegistrResponseFromJson(Map<String, dynamic> json) =>
    UserRegistrResponse(
      access_token: json['access_token'] as String,
      refresh_token: json['refresh_token'] as String,
      token_type: json['token_type'] as String,
    );

Map<String, dynamic> _$UserRegistrResponseToJson(
  UserRegistrResponse instance,
) => <String, dynamic>{
  'access_token': instance.access_token,
  'refresh_token': instance.refresh_token,
  'token_type': instance.token_type,
};
