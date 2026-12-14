import 'dart:convert';
import 'dart:io';

import 'package:lesson135_7/model/post.dart';
import 'package:http/http.dart' as http;

class DeleteApiService{
  Future<void> deletePost({required  postId}) async {
    final url = Uri.parse('http://localhost:3000/posts/$postId');
    try {
      final response = await http.delete(url);

      if (response.statusCode != 200) {
        throw HttpException(
            'Не удалось удалить пост. Код сервера: ${response.statusCode}');
      }

      print('Пост успешно удален. Post ID: $postId');
    } on SocketException {
      print('Не удается получить доступ к рессурсу');
    } on FormatException {
      print('Не правильный формат данных');
    } catch (erorr) {
      print(erorr);
    }
  }
}