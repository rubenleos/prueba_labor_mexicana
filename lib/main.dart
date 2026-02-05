import 'package:flutter/material.dart';
import 'package:flutter_application_1/color.dart';
import 'package:flutter_application_1/counter_page.dart';
import 'package:flutter_application_1/map.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      initialRoute: 'tarea',
      routes: {
        'statefull': (BuildContext context) => CounterPage(),
        'circle': (BuildContext context) => SimpleColorPage(),
        'tarea':(BuildContext context) => ListaTareaPage()
      },
    );
  }
}
