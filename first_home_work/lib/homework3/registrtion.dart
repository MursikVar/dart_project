import 'package:first_home_work/homework3/user.dart';
import 'package:first_home_work/homework3/user_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  //password
  bool _chekPassword = true;
  bool _chekRepiatPassword = true;

  //controllers
  final _nameContriller = TextEditingController();
  final _phoneContriller = TextEditingController();
  final _emailContriller = TextEditingController();
  final _lifeContriller = TextEditingController();
  final _passwordContriller = TextEditingController();
  final _repiatPasswordContriller = TextEditingController();

  //key
  final _formKey = GlobalKey<FormState>();

  //country
  final List<String> _countres = ['','Russia', 'Japan', 'China', 'India', 'USA'];
  String? _selectCountry;

  //Help Metod
void _submitForm(){
  if(_formKey.currentState!.validate()){
    _formKey.currentState!.save();
    _showDialog(name: _nameContriller.text);
    print('Name: ${_nameContriller.text}');
    print('Name: ${_phoneContriller.text}');
    print('Name: ${_emailContriller.text}');
  }
  else{
    _showMessage('Error');
  }
}

void _showMessage(String message){
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, style: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 20
      ),),
      duration: Duration(seconds: 3),
      backgroundColor: Colors.amberAccent ,
    )
  );
}

void _showDialog({required String name}){
  showDialog(
    context: context, 
    builder: (context) {
      return AlertDialog(
        title: Text('Регистрация прошла успешно'),
        content: Text('$name Добро пожаловать!'),
        actions: [
          ElevatedButton(
            onPressed: (){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (builder) => UserInformation(userInfo: newUser)));
            }, 
            child: Text('NICE'))
        ],
      );
    }
  );
}

//Validators
String? _validName(String? value){
  final _nameExp = RegExp(r'^[A-Za-z]+$');
  if(value!.isEmpty){
    return 'Введите ваше ФИО';
  }
  else if(!_nameExp.hasMatch(value)){
    return 'Error';
  }
  else{
    return null;
  }
}

String? _validEmail(String? value){
  if(value!.isEmpty){
    return 'Введите почту';
  } else if(!_emailContriller.text.contains('@')){
    return 'Error @';
  }else{
    return null;
  }
}

String? _validPhone(String? value){
  final _phoneExp = RegExp(r'^\d{3}-\d{3}-\d{4}$');
  if(value!.isEmpty){
    return 'ВВедите ваш номер телефона';
  }
  else if(_phoneExp.hasMatch(value)){
    return 'Error';
  }
  else{
    return null;
  }
}


String? _validPassword(String? value)
{
  if(value!.isEmpty){
    return 'Введите пароль';
  }
  else if(_repiatPasswordContriller.text != _passwordContriller.text){
    return 'Проверьте пароль';
  }
  else{
    return null;
  }
}

  User newUser = User();

  @override
  void dispose() {
    super.dispose();
    _nameContriller.dispose();
    _phoneContriller.dispose();
    _emailContriller.dispose();
    _lifeContriller.dispose();
    _passwordContriller.dispose();
    _repiatPasswordContriller.dispose();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form HomeWork'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _nameContriller,
              autofocus: true,
              validator: _validName,
              onSaved: (newValue) => newUser.name = newValue,
              /*------------------------*/
              decoration: InputDecoration(
                labelText: 'Ваше ФИО *',
                icon: Icon(Icons.person),
                suffixIcon: GestureDetector(
                  onTap: () {
                  _nameContriller.clear();
                },
                child: Icon(Icons.delete, color: Colors.redAccent.shade400,),
              ),
              enabledBorder: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                borderSide: BorderSide(color: Colors.green.shade300, width: 3),
                ) 
              )
            ), // name*
            SizedBox(height: 20),
            TextFormField(
              controller: _phoneContriller,
              validator: _validPhone,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onSaved: (newValue) => newUser.phone = newValue,
              /*------------------------*/
              decoration: InputDecoration(
                labelText: 'Ваш номер телефона*',
                icon: Icon(Icons.phone),
                suffixIcon: GestureDetector(
                  onTap: () {
                    _phoneContriller.clear();
                  },
                  child: Icon(Icons.delete_forever, color: Colors.red.shade300,),
                ),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.yellow.shade300, width: 3),
                ) 
              ),
            ), // phone*
            SizedBox(height: 20),
            TextFormField(
              controller: _emailContriller,
              validator: _validEmail,
              onSaved: (newValue) => newUser.email = newValue,
              /*------------------------*/
              decoration: InputDecoration(
                labelText: 'Ваш Email* ',
                icon: Icon(Icons.email_outlined),
                suffixIcon: GestureDetector(
                  onLongPress: () => _emailContriller.clear(),
                  child: Icon(Icons.delete_forever_sharp, color: Colors.amber,),
                ),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.red.shade300, width: 3),
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ), // email
            SizedBox(height: 20),
            DropdownButtonFormField(
              onSaved: (newValue) => newUser.country = newValue,
              items: _countres.map((country) {
                return DropdownMenuItem(
                  value: country,
                  child: Text(country),
                );
              },).toList(),
              onChanged: (value) {
                setState(() {
                  _selectCountry = value;
                });
              },
              value: _selectCountry,
              decoration: InputDecoration(
                icon: Icon(Icons.place_outlined),
                labelText: 'Ваша страна',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20,),
            TextFormField(
              controller: _lifeContriller,
              onSaved: (newValue) => newUser.story = newValue,
              /*----------------*/
              decoration: InputDecoration(
              labelText: 'Ваша история',
              icon: Icon(Icons.history_edu_outlined),
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.blue.shade300, width: 3),
                ),
              ),
              maxLines: 3,
              inputFormatters: [LengthLimitingTextInputFormatter(100)],
            ), // life story
            SizedBox(height: 20),
            TextFormField(
              controller: _passwordContriller,
              obscureText: _chekPassword,
              validator: _validPassword,
              /*--------------------------*/
              decoration: InputDecoration(
                labelText: 'Ваш пароль*',
                icon: Icon(Icons.password),
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: (){
                    setState(() {
                      _chekPassword = !_chekPassword;
                    });
                  }, 
                  icon: Icon(
                    _chekPassword ? Icons.visibility : Icons.visibility_off
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.purple.shade300, width: 3),
                ),
              ),
            ), // password
            SizedBox(height: 20),
            TextFormField(
              controller: _repiatPasswordContriller,
              obscureText: _chekRepiatPassword,
              /*--------------------------*/
              decoration: InputDecoration(
                labelText: 'Повторите пароль*',
                icon: Icon(Icons.password),
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: (){
                    setState(() {
                      _chekRepiatPassword = !_chekRepiatPassword;
                    });
                  }, 
                  icon: Icon(
                    _chekRepiatPassword ? Icons.visibility : Icons.visibility_off
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(color: Colors.orange.shade300, width: 3),
                ),
              ),
            ), // repiat password
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitForm,
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.blueAccent),
              ),
              child: Text(
                'Отрпавить',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
