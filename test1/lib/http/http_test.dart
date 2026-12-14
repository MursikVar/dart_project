import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Http extends StatefulWidget {
  const Http({super.key});

  @override
  State<Http> createState() => _HttpState();
}

class _HttpState extends State<Http> 
{
  @override
  void initState() {
    super.initState();
    loadData();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Network'),
          centerTitle: true,
        ),
        body: Container(),
      ),
    );
  }
}

Future<http.Response> getData() async{
  final url = Uri.https('about.google', '/static/data/locations.json');
  return await http.get(url);
}

void loadData(){
  getData().then((response){
    if(response.statusCode ==200){
      print(response.body);
    }
    else{
      print('Error: ${response.statusCode}');
    }
  }).catchError((error) => debugPrint(error.toString()));
}