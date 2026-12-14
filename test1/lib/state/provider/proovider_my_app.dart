import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test1/state/provider/changeProvider/count_page.dart';
import 'package:test1/state/provider/eventProvider/eventProvider.dart';
import 'package:test1/state/provider/eventProvider/my_event_page.dart';
import 'package:test1/state/provider/futureProvider/user.dart';
import 'package:test1/state/provider/futureProvider/user_page.dart';

class MyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: CountProvider()),
        FutureProvider<List<User>>(create: (_) async => UserProvider().loadUserData(), initialData: [],),
        StreamProvider(create: (_) => EventProvider().intStream(), initialData: 0) 
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text('Provider Demo'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.add, color: Colors.white)),
              Tab(icon: Icon(Icons.person, color: Colors.white)),
              Tab(icon: Icon(Icons.message, color: Colors.white)),
            ],
          ),
        ),
        body: TabBarView(
          children: [MyCountPage(), MyUserPage(),MyEventPage() ],
        ),
      ),
    );
  }
}


