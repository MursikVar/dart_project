import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test2/module/authentication/registration/model/registration_response.dart';

part 'registration_state.freezed.dart';

@freezed
abstract class RegistrationState with _$RegistrationState{
  const factory RegistrationState.initial() = _Initial;
  const factory RegistrationState.loading() = _Loading;
  const factory RegistrationState.succes(RegistrationResponse response) = _Succes;
  const factory RegistrationState.failure(String error) = _Failure;


}