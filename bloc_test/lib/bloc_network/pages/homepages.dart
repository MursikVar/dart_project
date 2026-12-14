import 'package:bloc_test/bloc_network/bloc/user_bloc.dart';
import 'package:bloc_test/bloc_network/services/user_repository.dart';
import 'package:bloc_test/bloc_network/widgets/actions_button.dart';
import 'package:bloc_test/bloc_network/widgets/user_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePages extends StatelessWidget {
  HomePages({super.key});
  final userRepository = UserRepository();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserBloc(userRepository: userRepository),
      child: Scaffold(
        appBar: AppBar(
          title: Text('BLoC Network'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ActionsButton(),
            Expanded(child: UserList()),
          ],
        ),
      ),
    );
  }
}
