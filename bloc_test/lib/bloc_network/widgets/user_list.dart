import 'package:bloc_test/bloc_network/bloc/user_bloc.dart';
import 'package:bloc_test/bloc_network/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserBloc, UserState>(
      builder: (context, state) {
        if (state is UserEmptyState) {
          return Center(child: Text('no user'));
        }
        if (state is UserLoadingState) {
          return Center(child: CircularProgressIndicator());
        }
        if (state is UserLoadedgState) {
          return ListView.builder(
            itemCount: 20,
            itemBuilder: (context, index) => Container(
              color: index % 2 == 0 ? Colors.white70 : Colors.blue[300],
              child: ListTile(
                leading: Text('Id : 1'),
                title: Column(
                  children: [
                    Text('My Name: '),
                    Column(
                      children: [
                        Text('Email: test@test.ru '),
                        Text('phone: 123456789 '),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        if(state is UserErrorState){
          return  Center(child: Text('Error'));
        }
        return SizedBox.shrink();
      },
    );
  }
}
