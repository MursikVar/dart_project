import 'package:dio/dio.dart';
import 'package:test2/services/constant/dio_service.dart';
import 'package:test2/module/authentication/login/model/login.dart';
import 'package:test2/module/authentication/login/model/login_response.dart';

class LoginRepository {
  final Dio _dio = DioService().dio;

  Future<LoginResponse> loginUser(Login request) async{
    try{
      final response = await _dio.post('/api/v1/auth/login', data: request.toJson());
      if(response.statusCode ==200){
        return LoginResponse.fromJson(response.data);
      }else{
        throw Exception('Error ${response.statusCode}');
      }
    }on DioException catch(e){
      throw Exception('Error $e');
      
    }
  }
}