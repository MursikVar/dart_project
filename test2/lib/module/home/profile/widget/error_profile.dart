import 'package:flutter/material.dart';
import 'package:test2/module/authentication/pages/autentication_page.dart';
import 'package:test2/services/shared/shared_token.dart';

Widget errorProfile(BuildContext context, String error) {
  switch (error) {
    case '404':
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Отсуствует соединение....'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await SharedToken().logout();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => AutenticationPage()),
                );
              },
              child: Text('Войти еще раз'),
            ),
          ],
        ),
      );

    case '401':
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Кажется время сессии вышло...'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await SharedToken().logout();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => AutenticationPage()),
                );
              },
              child: Text('Войти еще раз'),
            ),
          ],
        ),
      );

    default:
      return Center();
  }
}
