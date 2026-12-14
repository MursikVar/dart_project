// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_password.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdatePassword _$UpdatePasswordFromJson(Map<String, dynamic> json) =>
    UpdatePassword(
      access_token: json['access_token'] as String,
      new_password: json['new_password'] as String,
    );

Map<String, dynamic> _$UpdatePasswordToJson(UpdatePassword instance) =>
    <String, dynamic>{
      'access_token': instance.access_token,
      'new_password': instance.new_password,
    };
