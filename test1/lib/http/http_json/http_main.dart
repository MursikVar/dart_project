import 'package:flutter/material.dart';
import 'package:test1/http/http_json/get_offices.dart';
// import 'package:test1/http/http_json/ofifices.dart'; // ручная сериализация(десериализация) файлов json
import 'package:test1/http/http_json/offices_automatic.dart'; // автоматически генерируемая сериализация(десериализация) файлов json

class HttpMain extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter from Json', home: _MyHomePage());
  }
}

class _MyHomePage extends StatefulWidget {
  const _MyHomePage({super.key});

  @override
  State<_MyHomePage> createState() => __MyHomePageState();
}

class __MyHomePageState extends State<_MyHomePage> {
  Future<OfficesList>? officesList;

  @override
  void initState() {
    super.initState();
    officesList = getOfficesList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Json'), centerTitle: true),
      body: FutureBuilder<OfficesList>(
        future: officesList,
        builder: (context, snapShot) {
          if (snapShot.hasData) {
            return ListView.builder(
              itemCount: snapShot.data!.offices.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text('${snapShot.data!.offices[index].name}'),
                    subtitle: Text('${snapShot.data!.offices[index].address}'),
                    leading: Image.network(
                      '${snapShot.data!.offices[index].image}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            );
          } else if (snapShot.hasError) {
            return Text('Error ${snapShot.error}');
          }
          return Center(
            child: CircularProgressIndicator(
              color: Colors.blueAccent,
            )
          );
        },
      ), 
    );
  }
}
