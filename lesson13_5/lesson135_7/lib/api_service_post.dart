import 'dart:convert';
import 'dart:io';

import 'package:lesson135_7/model/post.dart';
import 'package:http/http.dart' as http;

class PostApiService{
  Future<void> createPost(Post newPost) async {
    final url = Uri.parse('http://localhost:3000/posts');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(newPost.toJson())
      );

      if(response.statusCode == 201){
        final creatredPost = Post.fromJson(json.decode(response.body));
        print('Пост успешно создан: Пост ID ${creatredPost.id}');
      }
      else{
        throw HttpException(
            'Не удалось создать пост. Код сервера: ${response.statusCode}');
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