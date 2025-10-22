import 'package:first_app_flutter/data/users.data.dart';
import 'package:first_app_flutter/widgets/appbar.dart';
import 'package:flutter/material.dart';

class Dialogos extends StatefulWidget {
  const Dialogos({super.key});

  @override
  State<Dialogos> createState() => _DialogosState();
}

class _DialogosState extends State<Dialogos> {
  // Clonamos la lista para simular eliminaciones
  late List usuarios;

  @override
  void initState() {
    super.initState();
    usuarios = List.from(Users.userList);
  }

  void mostrarSnackBar(String mensaje, {Color color = Colors.blue}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: const Duration(seconds: 2),
        backgroundColor: color,
        showCloseIcon: true,
      ),
    );
  }

  void eliminarUsuario(int index) async {
    final usuario = usuarios[index];

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirmar eliminación"),
        content: Text("¿Deseas eliminar a ${usuario.name}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Eliminar"),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      setState(() {
        usuarios.removeAt(index);
      });
      mostrarSnackBar("${usuario.name} eliminado", color: Colors.redAccent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: "Diálogos"),
      body: usuarios.isEmpty
          ? const Center(
              child: Text(
                "No hay usuarios disponibles.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.separated(
              itemCount: usuarios.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(usuarios[index].name),
                subtitle: Text(usuarios[index].email),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.phone),
                      onPressed: () {
                        mostrarSnackBar("Llamando a${usuarios[index].name}",
                            color: Colors.amber);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => eliminarUsuario(index),
                    ),
                  ],
                ),
              ),
              separatorBuilder: (context, index) => const Divider(),
            ),
    );
  }
}
