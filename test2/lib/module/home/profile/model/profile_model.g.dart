// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) => ProfileModel(
  login: json['login'] as String,
  user_name: json['user_name'] as String,
  avatar_url: json['avatar_url'] as String?,
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) =>
    <String, dynamic>{
      'login': instance.login,
      'user_name': instance.user_name,
      'avatar_url': instance.avatar_url,
      'bio': instance.bio,
    };
