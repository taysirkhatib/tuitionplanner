import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'pie_chart.dart';

const _hintBackground = Color(0xFFFFF4E0);

class ResultsBar extends StatelessWidget {
  final double beforeAid;
  final double aid;
  final double afterAid;
  final String hint;

  const ResultsBar({
    super.key,
    required this.beforeAid,
    required this.aid,
    required this.afterAid,
    required this.hint,
  });

  Widget buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(width: 16, height: 16, color: color),
        const SizedBox(width: 8),
        Text(label),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final paidPart = beforeAid > 0 ? afterAid / beforeAid : 1.0;

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Before aid: \$${beforeAid.toStringAsFixed(2)}'),
                      const SizedBox(height: 6),
                      Text('Aid: - \$${aid.toStringAsFixed(2)}'),
                      const Divider(),
                      Text(
                        'After aid: \$${afterAid.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                PieChart(paidPart: paidPart),
              ],
            ),
            const SizedBox(height: 16),
            buildLegend(teal, 'What you pay'),
            const SizedBox(height: 6),
            buildLegend(orange, 'What aid saves'),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _hintBackground,
                border: Border.all(color: orange),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Budget hint',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(hint),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}