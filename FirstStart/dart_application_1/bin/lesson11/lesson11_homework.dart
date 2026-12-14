import 'package:dart_application_1/lesson11/lesson11_homework_cube.dart';
import 'package:dart_application_1/lesson11/lesson11_homework_cuboid.dart';

void main(){
  final cuboid = Cuboid(2, 2, 3);
  final cub = Cube(2);
  print(cuboid.surfaceAria);
  print(cuboid.volume);
  print(cub.surfaceAria);
  print(cub.volume);
}

