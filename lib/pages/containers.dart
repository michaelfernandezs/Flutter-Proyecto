import 'package:flutter/material.dart';

class ContainerPages extends StatelessWidget {
  const ContainerPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Containers"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 177, 2, 180),
        // color del texto
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // El container es como un div de HTML
          Container(
            color: Colors.red,
            height: 100,
            width: 100,
          ),
          const SizedBox(height: 20),
          Container(
            height: 100,
            width: double.infinity,
            color: Colors.cyan,
            child: Image.network(
              'https://hips.hearstapps.com/hmg-prod/images/elden-ring-1-1623668281.jpg?crop=0.5625xw:1xh;center,top&resize=640:*',
              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            height: 100,
            width: double.infinity,
            color: Colors.amber,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // separa contenedores
              children: [
                Container(
                  width: 80,
                  height: 80,
                  color: Colors.deepPurple,
                ),
                Container(
                  width: 80,
                  height: 80,
                  clipBehavior: Clip.hardEdge, // redondea la imagen
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLR4MUpqLRGL4asj25WjwEtFEbIr9PIb0gUQ&sp',
                  ),
                ),
                 Container(
            width: 80,
            height: 80,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Image.asset(
              'assets/jja.jpg',
              fit: BoxFit.fill,
            ),
          ),
              ],
            ),
          ),
          // Tarea: contenedor pero con src desde assets
         
        ],
      ),
    );
  }
}
