import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:lesson135_7/model/post.dart';

class GetApiService {
  Future<void> fetchPost() async {
    final url = Uri.parse('http://localhost:3000/posts');
    try {
      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw HttpException(
            'Не удалось подключиться к серверу. Код сервера: ${response.statusCode}');
      }

      final jsonString = response.body;
      final List<dynamic> jsonList = jsonDecode(jsonString);
      final List<Post> posts =
          jsonList.map((post) => Post.fromJson(post)).toList();

      for (var post in posts) {
        print('Post ID: ${post.id} and Title: ${post.title}');
      }
    } on SocketException {
      print('Не удается получить доступ к рессурсу');
    } on FormatException {
      print('Не правильный формат данных');
    } catch (erorr) {
      print(erorr);
    }
  }
}
