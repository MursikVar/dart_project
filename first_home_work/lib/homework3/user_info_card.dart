import 'package:flutter/material.dart';

class UserCard extends StatelessWidget{
  final String title;
  final Icon icon;

  const UserCard(
    {
      required this.title,
      required this.icon,
    }
  );

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: icon,
    );
  }
}