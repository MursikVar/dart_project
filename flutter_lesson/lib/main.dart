import 'package:flutter/material.dart';
import 'package:flutter_lesson/memory/path_provider/path_main.dart';
import 'package:flutter_lesson/memory/shared_preference/shared_main.dart';

void main() {
  // runApp(PathMain()); //работа с файлами(чтение/запись) и путями сохранения файла
  runApp(SharedMain()); //работа с плагином SharedPreference
}
