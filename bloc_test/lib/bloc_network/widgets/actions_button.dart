import 'package:bloc_test/bloc_network/bloc/user_bloc.dart';
import 'package:bloc_test/bloc_network/bloc/user_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActionsButton extends StatelessWidget {
  const ActionsButton({super.key});

  @override
  Widget build(BuildContext context) {
    final UserBloc _userBloc = BlocProvider.of<UserBloc>(context);
    return Row(
      children: [
        ElevatedButton(
          onPressed: (){
            _userBloc.add(UserLoadEvent());
          }, 
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green
          ),
          child: Text('Load'),
        ),
        SizedBox(width: 20,),
        ElevatedButton(
          onPressed: (){
            _userBloc.add(UserClearEvent());
          }, 
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red
          ),
          child: Text('Clear'),
        )
      ],
    );
  }
}