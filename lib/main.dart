import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_application_3/developer_page.dart';
import 'package:flutter_application_3/homepage.dart';
import 'package:flutter_application_3/imageslider.dart';
import 'package:flutter_application_3/instagram.dart';
import 'package:flutter_application_3/product_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Midterm Keosomdeth',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/product': (context) => const ProductPage(title: 'Product'),
        '/developer': (context) => DeveloperPage(),
        '/imageslider': (context) => Imageslider(),
        '/Instagram': (context) => Instagram(),
      },
    );
  }
}
