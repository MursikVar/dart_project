import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test2/module/home/profile/model/profile_model.dart';

part 'profile_state.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState.initial() =_Initial;
  const factory ProfileState.loading() =_Loading;
  const factory ProfileState.loaded(ProfileModel profile) = _Loaded;
  const factory ProfileState.failure(String error) =_Failure;

}