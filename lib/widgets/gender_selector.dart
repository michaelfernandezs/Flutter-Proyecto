import 'package:first_app_flutter/core/app_colors.dart';
import 'package:first_app_flutter/core/text_styles.dart';
import 'package:flutter/material.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? genderSelected; // Guarda el género seleccionado
  double sliderValue = 50; // Valor inicial del slider

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Fila con los botones de género
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Botón Hombre
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      genderSelected = 'Hombre';
                    });
                  },
                  child: Container(
                    width: 120,
                    height: 50,
                    decoration: BoxDecoration(
                      color: genderSelected == 'Hombre'
                          ? Colors.blue
                          : AppColors.accent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue, width: 2),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.male,
                            color: genderSelected == 'Hombre'
                                ? Colors.white
                                : Colors.blue,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Hombre',
                            style: TextStyles.bodyStyle.copyWith(
                              color: genderSelected == 'Hombre'
                                  ? Colors.white
                                  : Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Botón Mujer
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      genderSelected = 'Mujer';
                    });
                  },
                  child: Container(
                    width: 120,
                    height: 50,
                    decoration: BoxDecoration(
                      color: genderSelected == 'Mujer'
                          ? Colors.pink
                          : AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.pink, width: 2),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.female,
                            color: genderSelected == 'Mujer'
                                ? Colors.white
                                : Colors.pink,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Mujer',
                            style: TextStyle(
                              fontSize: 16,
                              color: genderSelected == 'Mujer'
                                  ? Colors.white
                                  : Colors.pink,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Slider
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 260,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Valor:',
                        style: TextStyles.title,
                      ),
                      Text(
                        sliderValue.toStringAsFixed(0),
                        style: const TextStyle(
                          fontSize: 18,
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: sliderValue,
                    min: 0,
                    max: 100,
                    activeColor: Colors.blue,
                    inactiveColor: Colors.blueAccent,
                    onChanged: (value) {
                      setState(() {
                        sliderValue = value;
                      });
                    },
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '0',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Text(
                        '100',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
