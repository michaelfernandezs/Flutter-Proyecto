import 'package:flutter/material.dart';
import 'package:first_app_flutter/core/app_colors.dart';
import 'package:first_app_flutter/core/text_styles.dart';

class ImcResultCard extends StatelessWidget {
  const ImcResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Botón Calcular
     
        const SizedBox(height: 30),
        // Resultado
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.blueAccent, width: 2),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.blueAccent.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                'Tu IMC es:',
                style: TextStyles.title,
              ),
              const SizedBox(height: 10),
              Text(
                '22.3',
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _ImcRangeBox(label: 'Bajo', color: Colors.lightBlueAccent),
                  _ImcRangeBox(label: 'Normal', color: Colors.greenAccent),
                  _ImcRangeBox(label: 'Alto', color: Colors.orangeAccent),
                  _ImcRangeBox(label: 'Sobrepeso', color: Colors.redAccent),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ImcRangeBox extends StatelessWidget {
  final String label;
  final Color color;

  const _ImcRangeBox({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 60,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
  