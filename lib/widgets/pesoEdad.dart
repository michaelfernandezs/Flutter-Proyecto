import 'package:flutter/material.dart';
import 'package:first_app_flutter/core/app_colors.dart';
import 'package:first_app_flutter/core/text_styles.dart';

class WeightSelector extends StatefulWidget {
  const WeightSelector({super.key, required this.type});
  final String type; // 'peso' o 'edad'

  @override
  State<WeightSelector> createState() => _WeightSelectorState();
}

class _WeightSelectorState extends State<WeightSelector> {
  int value = 0;

  void increaseValue() => setState(() => value++);
  void decreaseValue() => setState(() {
        if (value > 0) value--;
      });

  @override
  Widget build(BuildContext context) {
    final isWeight = widget.type.toLowerCase() == 'peso';
    final unit = isWeight ? 'kg' : 'años';

    return Container(
      padding: const EdgeInsets.all(16),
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
          Text(
            isWeight ? 'Peso' : 'Edad',
            style: TextStyles.title.copyWith(color: Colors.blueAccent),
          ),
          const SizedBox(height: 10),
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            unit,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _circleButton(Icons.remove, decreaseValue),
              const SizedBox(width: 20),
              _circleButton(Icons.add, increaseValue),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onPressed) {
    return Ink(
      decoration: const ShapeDecoration(
        color: Color(0xFFE3F2FD),
        shape: CircleBorder(),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.blueAccent),
      ),
    );
  }
}
