import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/module/authentication/login/bloc/login_state.dart';
import 'package:test2/module/authentication/login/model/login.dart';
import 'package:test2/module/authentication/login/repositories/login_api.dart';
import 'package:test2/services/shared/shared_token.dart';

class LoginCubit extends Cubit<LoginState> {
  ///Это репозиторий, который отвечает за реальный HTTP-запрос к серверу (через dio).
  ///Он передан через конструктор – так мы отделяем бизнес-логику от UI и легко можем подменять реализацию (например, для тестов).
  final LoginRepository _loginRepository;

  ///this._authRepository – сокращённая запись: поле _authRepository инициализируется переданным значением.
  ///super(...) – передаёт начальное состояние в родительский класс Cubit.
  ///const LoginState.initial() – создаёт неизменяемый объект начального состояния (без полей). Константа возможна, потому что у initial нет параметров.
  ///Как только Cubit создан, он находится в состоянии initial.
  LoginCubit(this._loginRepository) : super(const LoginState.initial());

  Future<void> submitLogin(String login, String password) async{
    ///Эмиттим состояние загрузки
    emit(const LoginState.loading());

    try{
      ///Пытаемся выполнить запрос
      final  request = Login(login: login, password: password);
      final response = await _loginRepository.loginUser(request);

      ///сохранение токенов после успешной авторизации
      await SharedToken().saveToken(response.access_token, response.refresh_token);

      ///Эмиттим успешное состояние
      emit(LoginState.succes(response));
    }catch (e){
      emit(LoginState.failure(e.toString()));
    }
  }
}
