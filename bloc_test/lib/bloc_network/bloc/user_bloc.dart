import 'package:bloc_test/bloc_network/bloc/user_event.dart';
import 'package:bloc_test/bloc_network/bloc/user_state.dart';
import 'package:bloc_test/bloc_network/model/user.dart';
import 'package:bloc_test/bloc_network/services/user_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;
  UserBloc({required this.userRepository}) : super(UserEmptyState()) {
    on<UserLoadEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        final List<User> loadidUserList = await userRepository.getAllUsers();
        emit(UserLoadedgState(loadedUser: loadidUserList));
      } catch (_) {
        emit(UserErrorState());
      }
    });
    on<UserClearEvent>((event, emit) async{
      emit(UserEmptyState());
    });
  }
}
