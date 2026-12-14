import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:test2/module/authentication/login/bloc/login_cubit.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  ///создаем поля ввода
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  ///ключ для формы(глобальный)
  final _formKey = GlobalKey<FormState>();

  ///переменная для изменения состояния при показывании пароля
  bool _checkPassword = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: _loginController,
              validator: FormBuilderValidators.email(
                checkNullOrEmpty: true,
                errorText: 'Проверьте ваш email',
              ),
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: _passwordController,
              validator: FormBuilderValidators.password(
                errorText: 'Проверьте ваш пароль',
                minLength: 6,
                maxLength: 10,
                checkNullOrEmpty: true,
                minLowercaseCount: 1,
                minUppercaseCount: 1,
                minNumberCount: 1,
              ),
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _checkPassword = !_checkPassword;
                    });
                  },
                  icon: Icon(
                    _checkPassword ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
              obscureText: _checkPassword,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final login = _loginController.text.trim();
                final password = _passwordController.text.trim();
                if (_formKey.currentState!.validate()) {
                  context.read<LoginCubit>().submitLogin(login, password);
                }
              },
              child: Text('Войти'),
            ),
          ],
        ),
      ),
    );
  }
}
