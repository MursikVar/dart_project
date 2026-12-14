import 'package:bloc_test/bloc_network/model/user.dart';
import 'package:bloc_test/bloc_network/services/user_api_provider.dart';

class UserRepository {
  final UserApiProvider _userProvider = UserApiProvider();
  Future<List<User>>getAllUsers() => _userProvider.getUser();
}
