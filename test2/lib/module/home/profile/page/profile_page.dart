import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/module/home/profile/bloc/profile_cubit.dart';
import 'package:test2/module/home/profile/bloc/profile_state.dart';
import 'package:test2/module/home/profile/repositories/profile_repositories.dart';
import 'package:test2/module/home/profile/widget/error_profile.dart';
import 'package:test2/module/home/profile/widget/profie_screen.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(ProfileRepositories())..loadedProfile(),
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return state.when(
            initial: () => Center(child: Text('popo')),
            loading: () => Center(child: const CircularProgressIndicator()),
            loaded: (profile) => profileScreen(context, profile),
            failure: (error)  {
              print(error);
              return errorProfile(context, error);},
          );
        },
      ),
    );
  }
}
