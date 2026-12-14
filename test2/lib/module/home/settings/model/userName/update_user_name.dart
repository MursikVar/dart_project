import 'package:json_annotation/json_annotation.dart';

part 'update_user_name.g.dart';

@JsonSerializable()
class UpdateUserName {
  final String access_token;
  final String new_username;

  UpdateUserName({required this.access_token, required this.new_username});

  Map<String, dynamic> toJson() => _$UpdateUserNameToJson(this);
}