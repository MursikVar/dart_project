import 'package:flutter/material.dart';
import 'package:test2/module/authentication/pages/autentication_page.dart';
import 'package:test2/services/shared/shared_token.dart';

class Test1 extends StatelessWidget {
  const Test1({super.key});


  @override
  Widget build(BuildContext context) {
    return Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Test'),
        SizedBox(height: 30,),
        ElevatedButton(onPressed: () async{
          await SharedToken().logout();
          Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => AutenticationPage()),
        );
        } , child: Text('close'))
      ],
    ));
  }
}