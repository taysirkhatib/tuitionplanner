import 'package:flutter/material.dart';

class InputBars extends StatelessWidget {
  final ValueChanged<double> onPriceChanged;
  final ValueChanged<double> onAidChanged;
  final ValueChanged<double> onBudgetChanged;

  const InputBars({
    super.key,
    required this.onPriceChanged,
    required this.onAidChanged,
    required this.onBudgetChanged,
  });

  Widget buildInput(String label, ValueChanged<double> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        onChanged: (text) => onChanged(double.tryParse(text) ?? 0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildInput('Price per credit (\$)', onPriceChanged),
        buildInput('Financial aid (%)', onAidChanged),
        buildInput('My budget (\$)', onBudgetChanged),
      ],
    );
  }
}
