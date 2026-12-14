import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/module/home/profile/bloc/profile_state.dart';
import 'package:test2/module/home/profile/repositories/profile_repositories.dart';
import 'package:test2/services/shared/shared_token.dart';

class ProfileCubit extends Cubit<ProfileState> {
final ProfileRepositories _profileRepositories;

  ProfileCubit(this._profileRepositories) :  super(const ProfileState.initial());

  Future<void> loadedProfile() async{
    emit(ProfileState.loading());
    try{
      final token = await SharedToken().getToken();
      print(token);
      final profile = await _profileRepositories.getUserProfile(token);
      emit(ProfileState.loaded(profile));
    }catch(e){
      emit(ProfileState.failure(e.toString()));
    }
  }


}