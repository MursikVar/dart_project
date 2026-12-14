import 'package:flutter/material.dart';
import 'package:test1/component_ui/align.dart';
import 'package:test1/component_ui/center.dart';
import 'package:test1/component_ui/conteiner.dart';
import 'package:test1/component_ui/dynamic_llistView.dart';
import 'package:test1/component_ui/expended.dart';
import 'package:test1/component_ui/padding.dart';
import 'package:test1/component_ui/row_colomn.dart';
import 'package:test1/component_ui/stack.dart';
import 'package:test1/component_ui/static_listView.dart';
import 'package:test1/form/pages/form.dart';
import 'package:test1/http/http_json/http_main.dart';
import 'package:test1/http/http_test.dart';
import 'package:test1/navigation/OnGenerateRoute/onGenerateRoute_2.dart';
import 'package:test1/navigation/easy_data_transfer.dart';
import 'package:test1/navigation/easy_navigation.dart';
import 'package:test1/navigation/name_data_transmission.dart';
import 'package:test1/navigation/name_navigation.dart';
import 'package:test1/navigation/onGenerateRoute.dart';
import 'package:test1/StateWidget/stateFullWidget.dart';
import 'package:test1/StateWidget/stateLessWidget.dart';
import 'package:test1/state/InheritedWidget/inherited_main.dart';
import 'package:test1/state/provider/provider_main.dart';
import 'package:test1/state/scopedModel/scoped_model_main.dart'; 
import 'package:test1/state/state_main.dart';

void main() {
  // runApp(MyFirstApp()); первый запуск(тестовый)
  // runApp(StateFullWidget()); управление состоянием
  // ====================================
  // runApp(Paddings()); паддинг
  // runApp(Aligns()); произвольное расположение
  // runApp(Centers()); расположение по центру
  // runApp(Conteiners());  контейнер
  // runApp(rowAndColomn()); строки и колонки
  // runApp(Expended()); распределение пространства между элементами
  // runApp(Stack1()); создание стека (наложение одного виджета на другой)
  // runApp(StaticListview()); статический(короткий) список
  // runApp(DynamicLlistview()); //динамический сипсок
  //==================================================================== 
  // runApp(EasyNavigation()); // простая навигация
  // runApp(NameNavigation()); //навигация по имени 
  // runApp(EasyDataTransfer()); // простая передача данных
  // runApp(NameDataTransmission()); // передача данных между экранами по имени
  // runApp(Ongenerateroute()); //передача данных между экранами с помощью OnGenerateRoute
  // runApp(Ongenerateroute2()); //передача данных на предыдущий экран
  //=====================================================
  // runApp(Forms()); // работа с формами 
  //=====================================================
  // runApp(Http()); // простое получение данных в формате json
  // runApp(HttpMain()); // ручная и автоматическая сериализация(десериализация)
  //=====================================================
  // runApp(StateMain());  //управление состоянием setState() (Vanilla)
  // runApp(InheritedMain()); //управление состоянием InheritedWidget
  // runApp(ScopedModelMain()); // Управление состоянием ScpedModel()
  runApp(ProviderMain());
  
} 


