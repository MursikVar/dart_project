import 'dart:convert';
import 'dart:io';

import 'package:lesson135_7/model/post.dart';
import 'package:http/http.dart' as http;

class PutApiService{
  Future<void> updatePost(dynamic postId, Post updatedPost) async {
    final url = Uri.parse('http://localhost:3000/posts/$postId');
    try {
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(updatedPost.toJson())
      );

      if (response.statusCode != 200) {
        throw HttpException(
            'Не удалось обновить посты. Код сервера: ${response.statusCode}');
      }

      print('Пост успешно обновлен. Post ID: $postId');
    } on SocketException {
      print('Не удается получить доступ к рессурсу');
    } on FormatException {
      print('Не правильный формат данных');
    } catch (erorr) {
      print(erorr);
    }
  }
}