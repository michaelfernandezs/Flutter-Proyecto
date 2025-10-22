import 'package:first_app_flutter/widgets/appbar.dart';
import 'package:flutter/material.dart';

class Cards extends StatelessWidget {
  const Cards({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Cards',
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            Text('Cards Page'),
            CustomCard1(),
            CustomCard1(),
            CustomCard2(),
            CustomCard3(),
            ProductCard() // Cambiado de Favorite() a FavoriteCard()
          ],
        ),
      ),
    );
  }
}

class CustomCard1 extends StatelessWidget {
  const CustomCard1({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16), // Agregado const
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 10,
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.photo_album, color: Colors.deepPurple),
            title: const Text('Soy el título de la tarjeta'), // Agregado const
            subtitle: const Text( // Agregado const
              'Aquí estamos con la descripción de la tarjeta que quiero que ustedes vean para tener una idea de lo que quiero mostrarles',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16), // Agregado const
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () {}, child: const Text('Cancelar')), // Agregado const
                const SizedBox(width: 8), // Agregado const
                TextButton(onPressed: () {}, child: const Text('Ok')), // Agregado const
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomCard2 extends StatelessWidget {
  const CustomCard2({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16), // Agregado const
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          'https://occ-0-8407-2218.1.nflxso.net/dnm/api/v6/E8vDc_W8CLv7-yMQu8KMEC7Rrr8/AAAABYz4TznF0OFKkky82QgDNDgRdrUtz5d8SL1WkixM9Azkf8cENurC1OMoP9fvN8UrGyGLEvkxBvg9y6sZLoV4bz_1ySDSgdM7acTF.jpg?r=1e5',
          fit: BoxFit.cover,
          width: double.infinity,
          height: 200,
        ),
      ),
    );
  }
}

class CustomCard3 extends StatelessWidget {
  const CustomCard3({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 10,
      child: Column(
        children: [
          // Imagen similar a CustomCard2
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.network(
              'https://occ-0-8407-2218.1.nflxso.net/dnm/api/v6/E8vDc_W8CLv7-yMQu8KMEC7Rrr8/AAAABYz4TznF0OFKkky82QgDNDgRdrUtz5d8SL1WkixM9Azkf8cENurC1OMoP9fvN8UrGyGLEvkxBvg9y6sZLoV4bz_1ySDSgdM7acTF.jpg?r=1e5',
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
            ),
          ),
          // Contenido similar a CustomCard1
          const ListTile(
            leading: Icon(Icons.photo_album, color: Colors.deepPurple),
            title: Text('Card con Imagen y Botones'),
            subtitle: Text(
              'Esta es una combinación que incluye una imagen y botones de acción en la misma tarjeta',
            ),
          ),
          // Botones similares a CustomCard1
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {}, 
                  child: const Text('Cancelar')
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {}, 
                  child: const Text('Aceptar')
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  
}


class ProductCard extends StatefulWidget {
  const ProductCard({super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  int quantity = 1;

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 5,
      child: Column(
        children: [
          // Imagen del producto
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
            child: Image.network(
              'https://images.unsplash.com/photo-1542291026-7eec264c27ff?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80',
              width: double.infinity,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Información del producto (izquierda)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Zapatos Deportivos Nike',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Zapatos cómodos para running',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '\$89.99',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Solo botón de + con contador
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      // Número en el centro
                      SizedBox(
                        width: 30,
                        child: Text(
                          quantity.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // Solo botón de +
                      IconButton(
                        onPressed: incrementQuantity,
                        icon: const Icon(Icons.add, size: 18),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}