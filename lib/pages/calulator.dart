// 👈 importa la nueva página
import 'package:first_app_flutter/pages/imc.dart';
import 'package:first_app_flutter/widgets/pesoEdad.dart';
import 'package:first_app_flutter/widgets/resulado_widget.dart';
import 'package:flutter/material.dart';
import 'package:first_app_flutter/widgets/height_selector.dart';
import 'package:first_app_flutter/widgets/gender_selector.dart';

class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Calculadora IMC'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const GenderSelector(),
            const SizedBox(height: 25),
            const HeightSelector(),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Expanded(child: WeightSelector(type: 'peso')),
                SizedBox(width: 20),
                Expanded(child: WeightSelector(type: 'edad')),
              ],
            ),
            const SizedBox(height: 40),

            // 🔹 Botón que redirige
            SizedBox(
              width: 220,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 4,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ImcResultCard(),
                    ),
                  );
                },
                child: const Text(
                  'Calcular',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
