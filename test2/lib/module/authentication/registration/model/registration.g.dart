// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Registration _$RegistrationFromJson(Map<String, dynamic> json) => Registration(
  login: json['login'] as String,
  password: json['password'] as String,
  user_name: json['user_name'] as String,
);

Map<String, dynamic> _$RegistrationToJson(Registration instance) =>
    <String, dynamic>{
      'login': instance.login,
      'password': instance.password,
      'user_name': instance.user_name,
    };
