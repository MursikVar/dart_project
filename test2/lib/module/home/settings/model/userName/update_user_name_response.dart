import 'package:json_annotation/json_annotation.dart';

part 'update_user_name_response.g.dart';

@JsonSerializable()
class UpdateUserNameResponse {
  final String user_name;

  UpdateUserNameResponse({required this.user_name});

  factory UpdateUserNameResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserNameResponseFromJson(json);
}
