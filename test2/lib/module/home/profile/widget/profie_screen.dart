import 'package:flutter/material.dart';
import 'package:test2/module/authentication/pages/autentication_page.dart';
import 'package:test2/module/home/profile/model/profile_model.dart';
import 'package:test2/module/home/profile/repositories/profile_repositories.dart';
import 'package:test2/services/shared/shared_token.dart';

Widget profileScreen(BuildContext context, ProfileModel profile) {
  return Padding(
    padding: EdgeInsetsGeometry.all(20),
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(), //заполняет все свободное пространство экрана
          CircleAvatar(
            radius: 60,
            backgroundImage: profile.avatar_url != null
                ? NetworkImage(profile.avatar_url!)
                : null,
            child: profile.avatar_url == null
                ? Icon(Icons.person, size: 50)
                : null,
          ),
          SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
                child: Row(
                  children: [
                    Icon(Icons.email, size: 20, color: Colors.blue[400]),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        profile.login,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
                child: Row(
                  children: [
                    Icon(Icons.person, size: 20, color: Colors.blue[400]),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        profile.user_name,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
                child: Row(
                  children: [
                    Icon(Icons.add_comment, size: 20, color: Colors.blue[400]),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        profile.bio ?? 'Кажется тут должно быть описание :)',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final token = await SharedToken().getToken();
                await SharedToken().logout();
                ProfileRepositories().logoutUser(token);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => AutenticationPage()),
                );
              },
              child: Text('Выйти'),
            ),
          ),
        ],
      ),
    ),
  );
}
