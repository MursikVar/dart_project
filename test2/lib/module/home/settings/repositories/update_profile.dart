import 'package:dio/dio.dart';
import 'package:test2/module/home/settings/model/login/update_login.dart';
import 'package:test2/module/home/settings/model/login/update_login_response.dart';
import 'package:test2/module/home/settings/model/password/update_password.dart';
import 'package:test2/module/home/settings/model/userName/update_user_name.dart';
import 'package:test2/module/home/settings/model/userName/update_user_name_response.dart';
import 'package:test2/services/constant/dio_service.dart';

class UodateProfile {
  final Dio _dio = DioService().dio;

  Future<UpdateLoginResponse> updateLogin(
    String access_token,
    String new_login,
  ) async {
    try {
      final request = UpdateLogin(
        access_token: access_token,
        new_login: new_login,
      );
      final response = await _dio.patch(
        '/api/v1/user/update/login',
        options: Options(headers: {'Authorization': 'Bearer $access_token'}),
        data: request.toJson(),
      );
      if (response.statusCode == 200) {
        return UpdateLoginResponse.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<UpdateUserNameResponse> updateUserName(
    String access_token,
    String new_username,
  ) async {
    try {
      final request = UpdateUserName(
        access_token: access_token,
        new_username: new_username,
      );
      final response = await _dio.patch(
        '/api/v1/user/update/username',
        options: Options(headers: {'Authorization': 'Bearer $access_token'}),
        data: request.toJson(),
      );
      if (response.statusCode == 200) {
        return UpdateUserNameResponse.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> updatePassword(String access_token, String new_password) async {
    try {
      final request = UpdatePassword(
        access_token: access_token,
        new_password: new_password,
      );
      await _dio.patch(
        '/api/v1/user/update/password',
        options: Options(headers: {'Authorization': 'Bearer $access_token'}),
        data: request.toJson(),
      );
    } on DioException catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<void> deleteProfile(String access_token) async{
    try{
      await _dio.delete('api/v1/user/me',        options: Options(headers: {'Authorization': 'Bearer $access_token'}),);
    }on DioException catch(e){
      throw Exception('Error: $e');
    }
  }
}
