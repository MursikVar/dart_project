import 'package:flutter/material.dart';

class Hoomework2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Weather :)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),),
          backgroundColor: Colors.greenAccent,
        ),
        
        body:_buildBody(),
        backgroundColor: Colors.deepOrangeAccent,
      ),
    );
  }
}

Widget _buildBody (){
  return SingleChildScrollView(
    child: Column(
        children: [
          _searchCity(),
          _cityInfo(),
          _temperature(),
          _extraWeather(),
          SizedBox(
            height: 100,
            child:_bodyListView() ,
          )
        ],
      ),
  );
}

Widget _bodyListView(){
  return ListView(
    scrollDirection: Axis.horizontal, //горизонтальный скрол
    itemExtent:300, //устанавливаем значение ширины или высоты каждого дочернего элемента
    children: [
      Card(
        child: ListTile(
          title: Text('Sun'),
          subtitle: Text('Today Clear'),
          leading: Icon(Icons.wb_sunny), // вывод иконки слева
          trailing: Icon(Icons.keyboard_arrow_right), // вывод иконки справа
        ),
      ),
      Card(
        child: ListTile(
          title: Text('Cloudy'),
          subtitle: Text('Today Cloudy'),
          leading: Icon(Icons.wb_cloudy),
          trailing: Icon(Icons.keyboard_arrow_right),
        ),
      ),
      Card(
        child: ListTile(
          title: Text('Snow'),
          subtitle: Text('Today Snow'),
          leading: Icon(Icons.ac_unit),
          trailing: Icon(Icons.keyboard_arrow_right),
        ),
      ),
    ],
  );
}



Row _searchCity(){
  return Row(
    children: [
      Icon(
        Icons.search,
        color: Colors.white60,
        size: 30,
      ),
      SizedBox(width: 15,), 
      Text('Enter City Name', style: TextStyle(
        color: Colors.white60,
        fontWeight: FontWeight.bold,
        fontSize: 20
      ),)
    ],
  );
}

Widget _cityInfo(){
  return Padding(
    padding:EdgeInsets.only(top: 15, bottom: 20),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Tomsk Oblast, RU', style: TextStyle(color: Colors.white, fontSize: 35),),
        Text('Sunday, May 20, 2020', style: TextStyle(color: Colors.white, fontSize: 20),),
      ],
    ),
  );
}

Row _temperature(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.wb_sunny,
        color: Colors.white,
        size: 60,
      ),
      SizedBox(width: 20,),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('15* C', style: TextStyle(
            color: Colors.white,
            fontSize: 35
          ),),
          Text('Light Snow', style: TextStyle(
            color: Colors.white,
            fontSize: 20
          ),)
        ],
      )
    ],
  );
}

Row _extraWeather(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
     
    children: [
      Column(
        children: [
          Icon(Icons.cloudy_snowing, color: Colors.white, size: 30,), 
          Text('5\n%', style: TextStyle(
            color: Colors.white, 
            fontSize: 20
          ),),
        ],
      ),
      SizedBox(width: 30,),
      Column(
        children: [
          Icon(Icons.cloudy_snowing, color: Colors.white, size: 30,), 
          Text('3\n%', style: TextStyle(
            color: Colors.white, 
            fontSize: 20
          ),),
        ],
      ),
      SizedBox(width: 30,),
      Column(
        children: [
          Icon(Icons.cloudy_snowing, color: Colors.white, size: 30,), 
          Text('20\n%', style: TextStyle(
            color: Colors.white, 
            fontSize: 20
          ),),
        ],
      ),
    ],
  );
}

