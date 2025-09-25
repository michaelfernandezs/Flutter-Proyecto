import 'package:flutter/material.dart';

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Botones'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 2, 13, 167),
        foregroundColor: Colors.white,
      ),
      body:Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(onPressed: () {}, child: Text('Botón 1', style: TextStyle(
              color: Colors.purple, fontSize: 20
            ),)),
            ElevatedButton(onPressed: () {}, child: Text('Botón 2', style: TextStyle(
              fontSize: 20
            ),)),
            OutlinedButton(onPressed: () {}, child: Text('Botón 3', style: TextStyle(
              fontSize: 20
            ),)),
            IconButton(onPressed: () {}, icon: Icon(Icons.place, size: 30, color: Colors.purple,)),
            ElevatedButton.icon(onPressed: () {}, icon: Icon(Icons.accessible_forward), label: Text('Botón 4', style: TextStyle(
              fontSize: 20
            ),)),
          ],
      
        
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: Icon(Icons.catching_pokemon),
      ),
    );
  }
}