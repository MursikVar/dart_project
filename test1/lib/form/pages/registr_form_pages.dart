import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:test1/form/model/user.dart';
import 'package:test1/form/pages/user_info.dart';

class RegistrFormPage extends StatefulWidget {
  @override
  _RegistrFormPageState createState() => _RegistrFormPageState();
}

class _RegistrFormPageState extends State<RegistrFormPage> {
  bool _checkPassword = true;
  bool _repeatPassword = true;

  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _lifeController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  List<String> _country = ['Russia', 'USA', 'China', 'Japan'];
  String? _selectedCountry;

  final _nameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _passFocus = FocusNode();

  User newUser = User();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _lifeController.dispose();
    _passController.dispose();
    _confirmPasswordController.dispose();
    _nameFocus.dispose();
    _phoneFocus.dispose();
    _passFocus.dispose();
    super.dispose();
  }

  void _fildFocusChange(
    BuildContext context,
    FocusNode currentFocus,
    FocusNode nexFocus,
  ) {
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nexFocus);
  }

void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      _showDilog(name: _nameController.text);
      print(
        'Name : ${_nameController.text}\n phone: ${_phoneController.text} \n email: ${_emailController.text} \n Life info: ${_lifeController.text}',
      );
    } else {
      _showMessage(message: 'psppsp');
    }
  }

  String? _validateName(String? value) {
    // Валидация, чтобы в имени были только буквы
    final _nameExp = RegExp(r'^[A-Za-z]+$'); // регулярное выражение!!!
    if (value!.isEmpty) {
      return 'Name is reqired';
    } else if (!_nameExp.hasMatch(value)) {
      return 'Please enter alphabetical characters';
    } else {
      return null;
    }
  }

  String? _validateEmail(String? value) {
    if (value!.isEmpty) {
      return 'error';
    } else if (!_emailController.text.contains('@')) {
      return 'Error @';
    } else {
      return null;
    }
  }

  String? _validatePassword(String? value) {
    if (_passController.text.length != 12) {
      return 'small';
    } else if (_confirmPasswordController.text != _passController.text) {
      return 'error';
    } else {
      return null;
    }
  }



  void _showMessage({required String message}){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 3),
        content: Text(message),
        backgroundColor: const Color.fromARGB(105, 3, 168, 244),
      )
    );
  }

  void _showDilog({required String name}){
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Registration GOOD'),
            content: Text(
              '$name is now a varified'
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => UserInfo(
                    userInformate: newUser,
                  )));
              },
              child: Text('OK'))
            ],
          ); 
      } ,);
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        title: Text('Register form'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            TextFormField(
              onSaved: (value) => newUser.name = value,
              autofocus: true,
              focusNode: _nameFocus,
              controller: _nameController,
              onFieldSubmitted: (_) {
                _fildFocusChange(context, _nameFocus, _phoneFocus);
              },
              decoration: InputDecoration(
                labelText: 'Full name*',
                hintText:
                    'What do people call you', // подсказка, при активации поля
                prefixIcon: Icon(
                  Icons.person,
                ), // иконка слева внутри поля ввода
                suffixIcon: GestureDetector(
                  onTap: (){
                    _nameController.clear();
                  },
                  child: Icon(
                    Icons.delete_outlined,
                    color: Colors.red,
                  ),
                ), // иконка справа внутри поля ввода (используется для редактиварования поля, отчистки поля и тд)
                enabledBorder: OutlineInputBorder(
                  // границы поля когда фокус не стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  // границы поля когда фокус  стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.amberAccent, width: 2),
                ),
              ),
              validator: _validateName,
            ),
            SizedBox(height: 15),
            TextFormField(
              onSaved: (value) => newUser.phone = value,
              controller: _phoneController,
              focusNode: _phoneFocus,
              onFieldSubmitted: (_) {
                _fildFocusChange(context, _phoneFocus, _passFocus);
              },
              decoration: InputDecoration(
                labelText: 'Phone number*',
                hintText: 'Where you can we reach you',
                helperText: '+7-000-000-00-00', // вспомогательный текст
                prefixIcon: Icon(Icons.phone),
                suffixIcon: GestureDetector(
                  onLongPress: () {
                    _phoneController.clear();
                  },
                  child: Icon(
                    Icons.delete_forever, color: Colors.red
                  )
                ),
                enabledBorder: OutlineInputBorder(
                  // границы поля когда фокус не стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  // границы поля когда фокус  стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.amberAccent, width: 2),
                ),
              ),
              keyboardType:
                  TextInputType.phone, //задаем тип ввода данных с клавиатуры
              inputFormatters: [
                FilteringTextInputFormatter
                    .digitsOnly, // фильрация ввода данных с клавиатуры
                // FilteringTextInputFormatter(RegExp(r'^[()\d -]{1,15}$'), allow: true),
              ],
              // validator: (value) => _validatePhoneNumber(value) ? null : 'Error',
            ),
            SizedBox(height: 15),
            TextFormField(
              onSaved: (value) => newUser.email = value,
              validator: _validateEmail,
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email Address',
                hintText: 'Your email',
                icon: Icon(
                  Icons.email_outlined,
                ), // отличается от prefixIcon тем, что поле ввода обрезается и иконка не входит в него
                enabledBorder: OutlineInputBorder(
                  // границы поля когда фокус не стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  // границы поля когда фокус  стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.amberAccent, width: 2),
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 20),
            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: 'Your country',
                icon: Icon(Icons.place_outlined),
                border: OutlineInputBorder(),
              ),
              items: _country.map((country) {
                return DropdownMenuItem(child: Text(country), value: country);
              }).toList(),
              onChanged: (data) {
                print(data);
                setState(() {
                  _selectedCountry = data;
                  newUser.country = data;
                });
              },
              value: _selectedCountry,
            ),
            SizedBox(height: 15),
            TextFormField(
              onSaved: (value) => newUser.story = value,
              controller: _lifeController,
              decoration: InputDecoration(
                labelText: 'Life Story',
                hintText: 'your info',
                enabledBorder: OutlineInputBorder(
                  // границы поля когда фокус не стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.black, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  // границы поля когда фокус  стоит на нем
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  borderSide: BorderSide(color: Colors.amberAccent, width: 2),
                ),
              ),
              maxLines: 3,
              inputFormatters: [LengthLimitingTextInputFormatter(100)],
            ),
            SizedBox(height: 15),
            TextFormField(
              focusNode: _passFocus,
              decoration: InputDecoration(
                labelText: 'Password*',
                hintText: 'Your password',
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
                icon: Icon(Icons.security),
                border: OutlineInputBorder(),
              ),
              obscureText: _checkPassword, // скрытие текста
              maxLength: 12,
              controller: _passController,
              validator: _validatePassword,
            ),
            SizedBox(height: 15),
            TextFormField(
              validator: _validatePassword,
              controller: _confirmPasswordController,
              decoration: InputDecoration(
                labelText: 'Confirm Password*',
                hintText: 'repeat your passwod',
                border: OutlineInputBorder(),
                icon: Icon(Icons.security),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _repeatPassword = !_repeatPassword;
                    });
                  },
                  icon: Icon(
                    _repeatPassword
                        ? Icons.visibility
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              obscureText: _repeatPassword,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _submitForm,
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.blueAccent),
              ),
              child: Text(
                'Submit Form',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }

  

  // bool _validatePhoneNumber(String input){
  //   final _phoneExp = RegExp(r'^\(\d\d\d)\d\d\d-\d\d\d\d$');
  //   return _phoneExp.hasMatch(input);
  // }
}
 