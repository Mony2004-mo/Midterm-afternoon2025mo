import 'package:flutter/material.dart';
import 'package:midterm_mo/Developer.dart';
import 'package:midterm_mo/Home.dart';
import 'package:midterm_mo/Products.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomePage(),
      routes: {
        '/home': (context) => HomePage(),
        '/product': (context) => ProductPage(),
        '/developer': (context) => DeveloperPage(),
      },
    );
  }
}
