import 'package:flutter/material.dart';
import 'package:flutter_lesson/memory/path_provider/read_write_file.dart';

class PathMain extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local file read/wtite Demo',
      home: ReadWriteFile(),
    );
  }
}