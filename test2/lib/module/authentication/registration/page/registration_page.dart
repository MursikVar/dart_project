import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/module/authentication/registration/bloc/registration_cubit.dart';
import 'package:test2/module/authentication/registration/bloc/registration_state.dart';
import 'package:test2/module/authentication/registration/repositories/registration_repository.dart';
import 'package:test2/module/authentication/registration/widget/registration_form.dart';
import 'package:test2/module/home/home_screen.dart';
import 'package:test2/module/home/profile/page/profile_page.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegistrationCubit(RegistrationRepository()),

      child: BlocConsumer<RegistrationCubit, RegistrationState>(
        listener: (context, state) {
          state.whenOrNull(
            succes: (response) => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen()),
            ),

            failure: (error) => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error),
                backgroundColor: Colors.deepOrangeAccent,
              ),
            ),
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: CircularProgressIndicator()),
            orElse: () => RegistrationForm(),
          );
        },
      ),
    );
  }
}
