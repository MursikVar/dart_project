import 'package:flutter/material.dart';
import 'package:test2/module/authentication/login/pages/login_screen.dart';
import 'package:test2/module/authentication/registration/page/registration_page.dart';

class AutenticationPage extends StatelessWidget {
  const AutenticationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(tabs: [
            Tab(text: 'Войти',),
            Tab(text: 'Зарегистрироваться',)
          ],),
        ),
        body: const TabBarView(children: [
          LoginScreen(),
          RegistrationPage()
        ]),
      ),
    );
  }
}