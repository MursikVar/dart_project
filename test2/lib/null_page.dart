import 'package:flutter/material.dart';
import 'package:test2/module/authentication/pages/autentication_page.dart';
import 'package:test2/module/home/home_screen.dart';
import 'package:test2/services/shared/shared_token.dart';

class NullPage extends StatefulWidget {
  const NullPage({super.key});

  @override
  State<NullPage> createState() => _NullPageState();
}

class _NullPageState extends State<NullPage> {
  @override
  void initState() {
    _checkAutorization();
    super.initState();
  }

  Future<void> _checkAutorization() async {
    final token = await SharedToken().checkToken();

    if (mounted) {
      if (token) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => AutenticationPage()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
