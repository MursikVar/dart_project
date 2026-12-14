import 'dart:convert';

import 'package:bloc_test/bloc_network/model/user.dart';
import 'package:http/http.dart' as http;
// import 'package:dio/dio.dart';

class UserApiProvider {
  // final dio = Dio();
  final url = 'https://jsonplaceholder.typicode.com/users';
  // Future<List<User>> getUser() async {
  //   final responce = await dio.get(
  //     'https://jsonplaceholder.typicode.com/users',
  //   );
  //   if (responce.statusCode == 200) {
  //     final List<dynamic> userJson = json.decode(responce.data);
  //     return userJson.map((json) => User.fromJson(json),).toList();
  //   }
  //   else{
  //     throw Exception('Error ${responce.statusCode}');
  //   }
  // }

  Future<List<User>> getUser() async {
    final responce = await http.get(Uri.parse(url));
    if (responce.statusCode == 200) {
      final List<dynamic> userJson = json.decode(responce.body);
      return userJson.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception('Error ${responce.statusCode}');
    }
  }
}
