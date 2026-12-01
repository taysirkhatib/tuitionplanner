import 'package:flutter/material.dart';

import 'app_colors.dart';

class ActionButtons extends StatelessWidget {
  final ValueChanged<int> onAddCourse;
  final VoidCallback onCalculate;

  const ActionButtons({
    super.key,
    required this.onAddCourse,
    required this.onCalculate,
  });

  void addCustomCourse(BuildContext context) {
    int credits = 0;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Custom course'),
        content: TextField(
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Number of credits'),
          onChanged: (text) => credits = int.tryParse(text) ?? 0,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (credits > 0) {
                onAddCourse(credits);
              }
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget buildButton(String text, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: buildButton('+ 3 cr', teal, () => onAddCourse(3))),
            const SizedBox(width: 8),
            Expanded(child: buildButton('+ 1 cr', teal, () => onAddCourse(1))),
            const SizedBox(width: 8),
            Expanded(
              child: buildButton(
                '+ Custom',
                navy,
                () => addCustomCourse(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: buildButton('CALCULATE', orange, onCalculate),
        ),
      ],
    );
  }
}
