import 'package:lesson135_7/api_service_delete.dart';
import 'package:lesson135_7/api_service_get.dart';
import 'package:lesson135_7/api_service_post.dart';
import 'package:lesson135_7/api_service_put.dart';
import 'package:lesson135_7/model/post.dart';

void main() async {
  print('Получение постов....');
  await GetApiService().fetchPost();

  print('\n============\n');
  final newPost = Post(id: 5 .toString(), title: 'Post 5', body: 'Body of post 5');
  print('Создание поста...');
  await PostApiService().createPost(newPost);

  print('\nПолечение нового списка постов');
  await GetApiService().fetchPost();

  print('\n============\n');

  final updatedId = 3 .toString(); 
  final updatedPost = Post(id: updatedId, title: 'NewUpdate Post', body: ' newUpdate Post 3');
  print('Обновление поста...');
  await PutApiService().updatePost(updatedId, updatedPost);

  print('\nПолечение нового списка постов');
  await GetApiService().fetchPost();

  print('\n============\n');

  print('Удаление поста...');
  await DeleteApiService().deletePost(postId: 3);

  print('\nПолечение нового списка постов');
  await GetApiService().fetchPost();
}
