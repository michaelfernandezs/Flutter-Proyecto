import 'package:flutter/material.dart';

class ColRow extends StatelessWidget {
  const ColRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Col row"),
        centerTitle: true,
        backgroundColor: Colors.green,
        //color del texto
        foregroundColor: Colors.white,
      ),

      body: Container(
        height: 200,
        color: Colors.grey,
        child: Row(
          //el main hace relacion al row 
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ElevatedButton(style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.black,
                ),onPressed: () {}, child: Text("Click")),
            ElevatedButton(style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.black,
                ),onPressed: () {}, child: Text("Click")),
            ElevatedButton(style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.black,
                ),onPressed: () {}, child: Text("Click")),

            Column(
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.favorite)),
                IconButton(onPressed: (){}, icon: Icon(Icons.read_more)),
                IconButton(onPressed: (){}, icon: Icon(Icons.wallet)),
                IconButton(onPressed: (){}, icon: Icon(Icons.cabin)),
              ],
            ),
            ],
        ),
      ),

    );
  }
}