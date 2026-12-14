import 'package:dio/dio.dart';

class DioService {
  static final DioService _instance = DioService._internal();
  factory DioService() => _instance;
  DioService._internal();

  final Dio dio = Dio(BaseOptions(
    baseUrl: 'http://90.188.92.183:8081/',
    headers: {
      'Content-Type' : 'application/json',
      'Accept': 'application/json',
    },
  ));
}