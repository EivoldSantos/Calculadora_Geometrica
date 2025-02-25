import 'package:flutter/material.dart';
import 'home.dart';
import 'square_area.dart';
import 'rectangle_area.dart';
import 'triangle_area.dart';
import 'number_info.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Geométrica',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Home(),
      routes: {
        '/square': (context) => SquareArea(),
        '/rectangle': (context) => RectangleArea(),
        '/triangle': (context) => TriangleArea(),
        '/number': (context) => NumberInfo(),
      },
    );
  }
}