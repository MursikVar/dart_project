import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test2/module/authentication/login/model/login_response.dart';

part 'login_state.freezed.dart';

@freezed
abstract class LoginState with _$LoginState{
    const factory LoginState.initial() = _Initial;
    const factory LoginState.loading() = _Loading;
    const factory LoginState.succes(LoginResponse response) = _Succes;
    const factory LoginState.failure(String error) = _Failure;
}