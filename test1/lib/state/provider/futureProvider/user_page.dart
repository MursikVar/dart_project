import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:test1/state/provider/futureProvider/user.dart';

class MyUserPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(15),
          child: Text('FutureProvider Example, users loaded from a File'),
        ),
        Consumer(
          builder: (context, List<User> users, _) {
            return Expanded(
              child: users.isEmpty
                  ? Container(child: Center(child: CircularProgressIndicator(color: Colors.blue,)))
                  : ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 50,
                          color: Colors.grey[(index * 200) % 400],
                          child: Center(child: Text('${users[index].firstName} ${users[index].lastName} | ${users[index].website}')),
                        );
                      },
                    ),
            );
          },
        ),
      ],
    );
  }
}

class UserProvider {
  final String _dataPath = "asset/assets/user.json";
  late List<User> users;

  Future<String> loadAssets() async {
    return await Future.delayed(Duration(seconds: 3), () async {
      return await rootBundle.loadString(_dataPath);
    });
  }

  Future<List<User>> loadUserData() async {
    var dataString = await loadAssets();
    Map<String, dynamic> jsonUserData = jsonDecode(dataString);
    users = UserList.fromFson(jsonUserData['users']).users;
    return users;
  }
}
