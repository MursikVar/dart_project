import 'package:shared_preferences/shared_preferences.dart';
import 'package:test2/model/registr_user.dart';

class SharedToken {
  static Future<void> saveToken(RegistrResponse response) async{
    final sharedToken = await SharedPreferences.getInstance();
    await sharedToken.setString('access_token', response.access_token);
    await sharedToken.setString('refresh_token', response.refresh_token);
  }

  static Future<void> logout() async{
    final sharedToken = await SharedPreferences.getInstance();
    await sharedToken.remove('access_token');
    await sharedToken.remove('refresh_token');
  }

  static Future<bool> checkToken() async{
    final sharedToken = await SharedPreferences.getInstance();
    return  sharedToken.containsKey('access_token');
  }
}