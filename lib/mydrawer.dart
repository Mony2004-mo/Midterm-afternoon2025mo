import 'package:flutter/material.dart';
import 'package:midterm_mo/Developer.dart';
import 'package:midterm_mo/Home.dart';
import 'package:midterm_mo/Products.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monee App 🌿',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/product': (context) => const ProductPage(),
        '/developer': (context) => const DeveloperPage(),
      },
    );
  }
}
