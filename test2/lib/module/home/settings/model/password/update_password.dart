import 'package:json_annotation/json_annotation.dart';

part 'update_password.g.dart';

@JsonSerializable()
class UpdatePassword {
  final String access_token;
  final String new_password;

  UpdatePassword({required this.access_token, required this.new_password});

  Map<String, dynamic> toJson() => _$UpdatePasswordToJson(this);
}