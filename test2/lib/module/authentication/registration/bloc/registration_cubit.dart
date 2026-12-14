import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/module/authentication/registration/bloc/registration_state.dart';
import 'package:test2/module/authentication/registration/model/registration.dart';
import 'package:test2/module/authentication/registration/repositories/registration_repository.dart';
import 'package:test2/services/shared/shared_token.dart';

class RegistrationCubit  extends Cubit<RegistrationState> {

  final RegistrationRepository _registrationRepository;

  RegistrationCubit(this._registrationRepository) : super(const RegistrationState.initial());

  Future<void> submitRegistration(String login, String password, String user_name) async{

    emit(const RegistrationState.loading());
    try{
      final request = Registration(login: login, password: password, user_name: user_name);
      final response = await _registrationRepository.registrationUser(request);

      await SharedToken().saveToken(response.access_token, response.refresh_token);

      emit(RegistrationState.succes(response));
    }catch(e)
    {
      throw Exception('Error $e');
    }
  }
}