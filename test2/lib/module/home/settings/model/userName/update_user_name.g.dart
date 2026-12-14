// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_user_name.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateUserName _$UpdateUserNameFromJson(Map<String, dynamic> json) =>
    UpdateUserName(
      access_token: json['access_token'] as String,
      new_username: json['new_username'] as String,
    );

Map<String, dynamic> _$UpdateUserNameToJson(UpdateUserName instance) =>
    <String, dynamic>{
      'access_token': instance.access_token,
      'new_username': instance.new_username,
    };
