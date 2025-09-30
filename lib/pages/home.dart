import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBar(
          title: Text('Mi primera app'),
          centerTitle: true,
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
        ),
        body:ListView(
          children: [
            ListTile(
              title: Text("opcion1"),
              leading: Icon(Icons.start),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {Navigator.pushNamed(context, '/buttons');},
              
            )
            ,ListTile(
              title: Text("Filas y columnas"),
              leading: Icon(Icons.view_column),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {Navigator.pushNamed(context, '/colraw');},
            ),
             ListTile(
              title: Text("cards"),
              leading: Icon(Icons.add_location_alt),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {},
            ),
            ListTile(
              title: Text("Ejercicios"),
              leading: Icon(Icons.calculate),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {Navigator.pushNamed(context, '/ejercicios');},
            )
              
          ],
        )
      );
  }
}