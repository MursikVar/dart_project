import 'package:dio/dio.dart';
import 'package:test2/module/home/profile/model/profile_model.dart';
import 'package:test2/services/constant/dio_service.dart';

class ProfileRepositories {
  final Dio _dio = DioService().dio;

  Future<ProfileModel> getUserProfile(String? access_token) async {
    try {
      final response = await _dio.get(
        '/api/v1/user/me',
        options: Options(headers: {'Authorization': 'Bearer $access_token'}),
      );
      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error: $e');
      print(e.response?.data);
    }
  }

  Future<void> logoutUser(String? access_token) async {
    try {
      await _dio.post('/api/v1/auth/logout',options: Options(headers: {'Authorization': 'Bearer $access_token'}), );
    } on DioException catch (e) {
      throw Exception('Error: $e');
    }
  }
}
