import 'package:first_home_work/homework3/user.dart';
import 'package:first_home_work/homework3/user_info_card.dart';
import 'package:flutter/material.dart';

class UserInformation extends StatelessWidget {
  User userInfo;
  UserInformation ({required this.userInfo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Ваша информация'),
      ),
      body: Card(
        child: Column(
          children: [
            UserCard(icon: Icon(Icons.person), title: '${userInfo.name}'),
            UserCard(title: '${userInfo.phone}', icon: Icon(Icons.phone)),
            UserCard(title: '${userInfo.email}', icon: Icon(Icons.email_outlined)),
            UserCard(
              title: '${userInfo.country?.isEmpty ?? true ? '' : userInfo.country}',
              icon: Icon(userInfo.country?.isEmpty ?? true ? null : Icons.map_rounded)
            ),
            UserCard(
              title: '${userInfo.story?.isEmpty ?? true ? '' : userInfo.story}',
              icon: Icon(userInfo.story?.isEmpty ?? true ? null : Icons.history_edu)
            )
          ],
        ),
      ),
    );
  }
}