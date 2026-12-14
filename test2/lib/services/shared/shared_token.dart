import 'package:shared_preferences/shared_preferences.dart';

class SharedToken {

  
  Future<void> saveToken(
    String access_token,
    String refresh_token,
  ) async {
    final sharedToken = SharedPreferencesAsync();
    await sharedToken.setString('access_token', access_token);
    await sharedToken.setString('refresh_token', refresh_token);
  }

  Future<void> logout() async {
    final sharedToken = SharedPreferencesAsync();
    await sharedToken.remove('access_token');
    await sharedToken.remove('refresh_token');
  }

  Future<bool> checkToken() async {
    final sharedToken = await SharedPreferences.getInstance();
    return sharedToken.containsKey('access_token');
  }

  Future<String?> getToken() async {
    final sharedToken = SharedPreferencesAsync();
    return sharedToken.getString('access_token');
  }
}
