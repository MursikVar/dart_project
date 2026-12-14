// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateLoginResponse _$UpdateLoginResponseFromJson(Map<String, dynamic> json) =>
    UpdateLoginResponse(
      access_token: json['access_token'] as String,
      login: json['login'] as String,
      refresh_token: json['refresh_token'] as String,
      token_type: json['token_type'] as String,
    );

Map<String, dynamic> _$UpdateLoginResponseToJson(
  UpdateLoginResponse instance,
) => <String, dynamic>{
  'access_token': instance.access_token,
  'refresh_token': instance.refresh_token,
  'token_type': instance.token_type,
  'login': instance.login,
};
