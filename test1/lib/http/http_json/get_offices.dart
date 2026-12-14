import 'dart:convert';
// import 'package:test1/http/http_json/ofifices.dart'; // ручная сериализация(десериализация) данный Json
import 'package:test1/http/http_json/offices_automatic.dart'; // автогенерируемая сериализация(десериализация) данный Json
import 'package:http/http.dart' as http;

Future<OfficesList> getOfficesList() async{
  final url = Uri.https('about.google', '/static/data/locations.json');
  final response = await http.get(url);
  if(response.statusCode == 200){
    return OfficesList.formJson(json.decode(response.body));
  }
  else{
    throw Exception('Error: ${response.statusCode}');
  }
}