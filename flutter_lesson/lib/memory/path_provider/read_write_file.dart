import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class ReadWriteFile extends StatefulWidget {
  const ReadWriteFile({super.key});

  @override
  State<ReadWriteFile> createState() => _ReadWriteFileState();
}

class _ReadWriteFileState extends State<ReadWriteFile> {
  final _textController = TextEditingController();

  static const String kLocalFileName = 'demo_localfile.txt';

  String _localFileContent = '';

  String _localFilePath = kLocalFileName;

  @override
  void initState() {
    super.initState();
    this._readFromLocalFile();
    this._getLocalFile.then((file) => setState(() {
      this._localFilePath = file.path;
    }));
    
  }

  @override
  Widget build(BuildContext context) {
    FocusNode textFieldFocusNode = FocusNode();
    return Scaffold(
      appBar: AppBar(
        title: Text('Local file read/wtite Demo'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Text('Write to local file'),
          TextField(
            controller: _textController,
            focusNode: textFieldFocusNode,
            maxLines: null,
            style: TextStyle(fontSize: 30),
          ),
          Wrap(
            children: [
              ElevatedButton(
                onPressed: () async {
                  await this._writeTextToLocalFile(this._textController.text);
                  this._textController.clear();
                  await this._readFromLocalFile();
                  log('Запислось');
                }, 
                child: Text('Save')
              ), 
              ElevatedButton(
                onPressed: () async {
                  this._readFromLocalFile();
                  this._textController.text = this._localFileContent;
                  FocusScope.of(context).requestFocus(textFieldFocusNode);
                  log('Загрузилось');
                },
                child: Text('Load')
              )
            ],
          ),
          SizedBox(height: 20,),
          Text('Local file dath:', style: Theme.of(context).textTheme.titleLarge,),
          Text(this._localFilePath, style: Theme.of(context).textTheme.headlineSmall,),
          SizedBox(height: 20,),
          Text('Local file content:', style: Theme.of(context).textTheme.titleLarge,),
          Text(this._localFileContent, style: Theme.of(context).textTheme.headlineSmall,),
        ],
      ),
    );
  }

  Future <String> get _getLocalPath async{ // метод который ищет путь к каталогу документов
    final directiry = await getApplicationDocumentsDirectory();
    return directiry.path;
  }

  Future<File> get _getLocalFile async{  //метод для определения ссылки на местоположения нашего файла
    final path = await _getLocalPath;
    return File('$path/$kLocalFileName');
  }

  //метод для записи в файл некоторой информации
  Future<File> _writeTextToLocalFile(String text) async{
    final file = await _getLocalFile;
    return file.writeAsString(text);
  }

  //метод для чтения информации из файла
  Future _readFromLocalFile() async{
    String content;
    try{
      final file = await _getLocalFile;
      content = await file.readAsString();
    }catch(e){
      content = 'Error $e';
    }

    setState(() {
      this._localFileContent = content;
    });
  }
}