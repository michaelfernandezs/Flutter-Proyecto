import 'package:flutter/material.dart';

class EjerciciosPage extends StatelessWidget {
  const EjerciciosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 3 columnas con 3 flias y 3 botones en cada fila de diferentes estils de boton elevated,icon,outlined sin appbar
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: () {}, child: Text("Elevated 1")),
              ElevatedButton(onPressed: () {}, child: Text("Elevated 2")),
              ElevatedButton(onPressed: () {}, child: Text("Elevated 3")),
            ],
          ),
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(onPressed: () {}, icon: Icon(Icons.home)),
              IconButton(onPressed: () {}, icon: Icon(Icons.star)),
              IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(onPressed: () {}, child: Text("Outlined 1")),
              OutlinedButton(onPressed: () {}, child: Text("Outlined 2")),
              OutlinedButton(onPressed: () {}, child: Text("Outlined 3")),
            ],
          ),
         
        ],
      ),
    );
  }
}