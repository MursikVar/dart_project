import 'package:json_annotation/json_annotation.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel {
  final String login;
  final String user_name;
  final String? avatar_url;
  final String? bio;

  ProfileModel({required this.login, required this.user_name, this.avatar_url, this.bio});

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);
}