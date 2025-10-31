import 'package:flutter/material.dart';

class Hola extends StatefulWidget {
  const Hola({super.key});

  @override
  State<Hola> createState() => _HolaState();
}

class _HolaState extends State<Hola> {
  @override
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
  Widget build(BuildContext context) {
    return Scaffold(
       appBar:AppBar(
          title: Text('Carrito de Compras'),
          backgroundColor: Colors.orange,
        ),
        body: Column(
          children: [
            // Título centrado con Center
            Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  '¡Bienvenido!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton.outlined(onPressed: () {}, icon: Icon(Icons.add_shopping_cart)),
                IconButton.outlined(onPressed: () {}, icon: Icon(Icons.star)),
                IconButton.outlined(onPressed: () {}, icon: Icon(Icons.add_shopping_cart)),
                IconButton.outlined(onPressed: () {}, icon: Icon(Icons.add_shopping_cart)),
                IconButton.outlined(onPressed: () {}, icon: Icon(Icons.add_shopping_cart)),
              ],
            ),

            SizedBox(height: 20),

            Container(
              width: 500,
              height: 200,
              color: Colors.grey[300],
              child: Image.network(
                'https://aluminiomonarca.mx/cdn/shop/articles/Pizza-casera-en-sarten_1100x.jpg?v=1663189071',
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 20),

            // Solo 3 contenedores
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Contenedor 1 con 3 imágenes
                  Container(
                    width: 120,
                    margin: EdgeInsets.all(5),
                    
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1513104890138-7c749659a591?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Contenedor 2 con 3 imágenes
                  Container(
                    width: 120,
                    margin: EdgeInsets.all(5),
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1513104890138-7c749659a591?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Contenedor 3 con 3 imágenes
                  Container(
                    width: 120,
                    margin: EdgeInsets.all(5),
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1513104890138-7c749659a591?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Expanded(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Espacio para el botón flotante
            SizedBox(height: 80),
          ],
        ),
        
        // Botón flotante
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            mostrarSnackBar("agregando a carritp");
          },
          backgroundColor: Colors.orange,
          icon: Icon(Icons.shopping_cart),
          label: Text('Carrito'),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}