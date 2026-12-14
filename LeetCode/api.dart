import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://local'));

  Future<List<Post>> fetchPosts() async {
    try {
      final response = await _dio.get('/api/posts');
      return (response.data as List).map((json) => Post.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Ошибка загрузки постов');
    }
  }

  Future<Post> createPost(Post post) async {
    final response = await _dio.post('/api/posts', data: post.toJson());
    return Post.fromJson(response.data);
  }
}