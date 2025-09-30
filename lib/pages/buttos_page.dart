import 'package:flutter/material.dart';

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔹 Estilo reutilizable con ButtonStyle
    final ButtonStyle estiloReutilizable = ButtonStyle(
      backgroundColor: MaterialStateProperty.all(Colors.green),
      foregroundColor: MaterialStateProperty.all(Colors.white),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      padding: MaterialStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Botones'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 2, 13, 167),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔹 Botones originales
            TextButton(
              onPressed: () {},
              child: const Text(
                'Botón 1',
                style: TextStyle(color: Colors.purple, fontSize: 20),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Botón 2', style: TextStyle(fontSize: 20)),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Botón 3', style: TextStyle(fontSize: 20)),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.place, size: 30, color: Colors.purple),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.accessible_forward),
              label: const Text('Botón 4', style: TextStyle(fontSize: 20)),
            ),
            ButtonTheme(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Botón 5', style: TextStyle(fontSize: 20)),
              ),
            ),

            const SizedBox(height: 20), // 🔹 Separador visual

            // 🔹 Ejemplo 1: styleFrom
            customButton(),

            const SizedBox(height: 10),

            // 🔹 Ejemplo 2: Reutilizable con ButtonStyle
            ElevatedButton(
              onPressed: () {},
              style: estiloReutilizable,
              child: const Text("Botón con estilo reutilizable"),
            ),

            const SizedBox(height: 10),

            // 🔹 Ejemplo 3: Global con Theme
            Theme(
              data: Theme.of(context).copyWith(
                elevatedButtonTheme: ElevatedButtonThemeData(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(fontSize: 18),
                    padding: const EdgeInsets.all(16),
                    
                  ),
                ),
              ),
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Botón con Theme"),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: const Icon(Icons.catching_pokemon),
      ),
    );
  }
}

class customButton extends StatelessWidget {
  const customButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        padding:
            const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: const Text("Botón con styleFrom"),
    );
  }
}
