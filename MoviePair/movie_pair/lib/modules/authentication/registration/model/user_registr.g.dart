// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_registr.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRegistr _$UserRegistrFromJson(Map<String, dynamic> json) => UserRegistr(
  login: json['login'] as String,
  password: json['password'] as String,
  username: json['username'] as String,
);

Map<String, dynamic> _$UserRegistrToJson(UserRegistr instance) =>
    <String, dynamic>{
      'login': instance.login,
      'password': instance.password,
      'username': instance.username,
    };
