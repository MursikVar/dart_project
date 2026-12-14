import 'package:flutter/material.dart';

class Vanilla extends StatefulWidget {
  const Vanilla({super.key});

  @override
  State<Vanilla> createState() => _VanillaState();
}

class _VanillaState extends State<Vanilla> {
  int _rating = 0;

  @override
  Widget build(BuildContext context) {
    double _size = 50;

    return Scaffold(
      appBar: AppBar(
        title: Text('Vanilla(setState())'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: IconButton(
                onPressed: (){
                  setState(() {
                    _rating = 1;
                  });
                },
                icon: (_rating >=1 ? Icon(Icons.star, size: _size,) : Icon(Icons.star_border, size: _size,)),
                color: Colors.blueAccent,
              ),
            ),
            Container(
              child: IconButton(
                onPressed: (){
                  setState(() {
                    _rating = 2;
                  });
                },
                icon: (_rating >=2 ? Icon(Icons.star, size: _size,) : Icon(Icons.star_border, size: _size,)),
                color: Colors.blueAccent,
              ),
            ),
            Container(
              child: IconButton(
                onPressed: (){
                  setState(() {
                    _rating =3;
                  });
                },
                icon: (_rating >=3 ? Icon(Icons.star, size: _size,) : Icon(Icons.star_border, size: _size,)),
                color: Colors.blueAccent,
              ),
            ),
            Container(
              child: IconButton(
                onPressed: (){
                  setState(() {
                    _rating =4;
                  });
                },
                icon: (_rating >=4 ? Icon(Icons.star, size: _size,) : Icon(Icons.star_border, size: _size,)),
                color: Colors.blueAccent,
              ),
            ),
            Container(
              child: IconButton(
                onPressed: (){
                  setState(() {
                    _rating =5;
                  });
                },
                icon: (_rating >=5 ? Icon(Icons.star, size: _size,) : Icon(Icons.star_border, size: _size,)),
                color: Colors.blueAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}