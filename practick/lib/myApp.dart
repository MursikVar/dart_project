import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Weather',
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
          backgroundColor: Colors.blueGrey,
          centerTitle: true,
          leading: IconButton(
            onPressed: () {},
            icon: Icon(Icons.menu, size: 30, color: Colors.white60),
          ), //размещение элементов в левой части AppBar
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.settings, size: 30, color: Colors.white54),
            ),
          ],
        ),
        body: _buildBody(),
      ),
    );
  }
}

Widget _buildBody() {
  return SingleChildScrollView(
    child: Column(
      children: [
        _headerImg(),
        SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _weatherDescriptoin(),
                Divider(),
                _temperature(),
                Divider(),
                _temperatureForecast(),
                Divider(),
                _footerRatings(),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Image _headerImg() {
  return Image(
    image: NetworkImage(
      'https://i.pinimg.com/736x/0f/57/7c/0f577ca327520f9bb97af79836bcecf8.jpg',
    ),
    fit: BoxFit.cover,
  );
}

Column _weatherDescriptoin() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(
        'Tuesday - May 22',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontSize: 32,
        ),
      ),
      Divider(),
      Text(
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque odio ligula, sagittis ut mi vel, tincidunt porttitor urna. Proin eu pretium diam. Curabitur gravida diam volutpat, fermentum nunc nec, accumsan odio.',
        style: TextStyle(color: Colors.black87),
      ),
    ],
  );
}

Row _temperature() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.wb_sunny, color: Colors.amber, size: 30),
      SizedBox(width: 16),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('15* C', style: TextStyle(color: Colors.blue)),
          Text('Mosckow', style: TextStyle(color: Colors.grey)),
        ],
      ),
    ],
  );
}

Wrap _temperatureForecast() {
  return Wrap(
    spacing: 10,
    children: List.generate(8, (int index) {
      return Chip(
        label: Text('${index + 20}* C', style: TextStyle(fontSize: 15)),
        avatar: Icon(Icons.wb_cloudy),
        backgroundColor: Colors.grey.shade300,
      );
    }),
  );
}

Row _footerRatings() {
  return Row(
      Text(
        'Info with weather',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade400,
          fontSize: 15,
        ),
      ),
      Icon(Icons.star_sharp, color: Colors.amberAccent),
      Icon(Icons.star_sharp, color: Colors.amberAccent),
      Icon(Icons.star_sharp, color: Colors.amberAccent),
      Icon(Icons.star_sharp, color: Colors.black45),
      Icon(Icons.star_sharp, color: Colors.black45),
    ],
  );
}
