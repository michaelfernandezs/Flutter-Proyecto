import 'package:flutter/material.dart';
import 'package:first_app_flutter/core/app_colors.dart';
import 'package:first_app_flutter/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  const HeightSelector({super.key});

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  double sliderValue = 160;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blueAccent, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Altura',
            style: TextStyles.title,
          ),
          const SizedBox(height: 10),
          Text(
            '${sliderValue.toStringAsFixed(0)} cm',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          Slider(
            value: sliderValue,
            min: 100,
            max: 220,
            activeColor: Colors.blueAccent,
            inactiveColor: Colors.blueAccent.withOpacity(0.2),
            divisions: 120,
            onChanged: (value) => setState(() => sliderValue = value),
          ),
        ],
      ),
    );
  }
}
