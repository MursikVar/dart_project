import 'dart:math';

import 'package:dio/dio.dart';

import 'api/registr_api.dart';
import 'models/email_otp.dart';
import 'models/login_user.dart';
// import 'models/registr_user.dart';
import 'models/update_name.dart';
import 'models/user_profile.dart';

// void main() async{
//   final String login = 'jovvnsjkvjsv@gmail.com';
//   final String user_name = 'pojmncs)';
//   final String password = 'anahahahahah';
//   var user = RegistrUser(login: login, password: password, user_name: user_name);
//   final registrApi = RegistrApi();

//   try{
//     RegistrResponse response = await registrApi.registrUser(user);
//     String token = response.access_token;
//     print(token);
//     UserProfile profile = await registrApi.getUserProfile(token);
//     print('${profile.login}   ${profile.user_name}');
//   }catch(e){
//     print('$e');
//   }
// }

// void main() async {
//   final String login = 'varechkinmark@bk.ru';
//   // final String user_name = 'pojmncs)';
//   final String password = 'Chertila0!';
//   var loginUser = LoginUser(
//     login: login,
//     password: password,
//   );
//   final registrApi = RegistrApi();
//   final String new_username = 'Mark';
//   var newUsername = UpdateName(new_username: new_username);

//   try {
//     LoginResponse response = await registrApi.loginUser(loginUser);
//     String token = response.access_token;
//     print(token);
//     print('==============================');
//     UserProfile profile = await registrApi.getUserProfile(token);
//     print('${profile.login}   ${profile.user_name}');
//     print('==============================');
//     UpdateResponse updateName = await registrApi.updateUser(token, newUsername);
//     print('${updateName.user_name}');
//     print('==============================');
//     UserProfile updateProfile = await registrApi.getUserProfile(token);
//     print('${updateProfile.login}   ${updateProfile.user_name}');
//   } catch (e) {
//     print('$e');
//   }
// }

void main() async {
  // final String loginUser = 'varechkinmark@bk.ru';
  // final String code = (Random().nextInt(999999)+100000).toString();
  // final login = EmailOtp(login: loginUser, code: code);
  // await RegistrApi().emailOtp(login);
  Test().getHttp();
}

class Test {
  final dio = Dio();

  void getHttp() async {
    final response = await dio.get('https://jsonplaceholder.typicode.com/users');
    print(response.data);
  }
}
