import 'package:flutter/material.dart';
import 'package:test1/form/model/user.dart';

class UserInfo extends StatelessWidget {

  User userInformate;
  UserInfo({required this.userInformate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('User Info'),
      ),
      body: Card(
        margin: EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              title: Text('${userInformate.name}', style: TextStyle(
                fontWeight: FontWeight.bold
              ),),
              subtitle: Text('${userInformate.story}'),
              leading: Icon(Icons.person),
              trailing: Text('${userInformate.country}'),
            ),
            ListTile(
              title: Text('${userInformate.phone}'),
              leading: Icon(Icons.phone),
            ),
            ListTile(
              title: Text('${userInformate.email}'),
              leading: Icon(Icons.email),
            )
          ],
        ),
      ),
    );
  }
}