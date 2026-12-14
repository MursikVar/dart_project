import 'package:dio/dio.dart';
import 'package:test2/module/authentication/registration/model/registration.dart';
import 'package:test2/module/authentication/registration/model/registration_response.dart';
import 'package:test2/services/constant/dio_service.dart';

class RegistrationRepository {
  final Dio _dio = DioService().dio;

  Future<RegistrationResponse> registrationUser(Registration request) async {
    try {
      final response = await _dio.post('/api/v1/auth/register', data: request.toJson());
      if (response.statusCode == 200) {
        return RegistrationResponse.fromJson(response.data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception(e);
    }
  }
}
