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
      home: Scaffold(
        body:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,       
            children: [
              const Text('columna 1'),
              const Text('columna 2'),
              const Text('columna 3'),
              FilledButton(onPressed: (){}, child: const Text('Boton')),
            
            ],
          ),
        ),
        appBar:  AppBar(
          title: Text('Mi primera app'),
          centerTitle: true,
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
