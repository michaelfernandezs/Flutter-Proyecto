import 'package:first_app_flutter/pages/buttos_page.dart';
import 'package:first_app_flutter/pages/col_raw.dart';
import 'package:first_app_flutter/pages/ejercicios.dart';
import 'package:first_app_flutter/pages/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  HomePage(),
      routes: {
        '/buttons': (context) => ButtonsPage(),
        '/colraw': (context) => ColRow(),
        '/ejercicios': (context) => EjerciciosPage(),
      },
    );
  }
}