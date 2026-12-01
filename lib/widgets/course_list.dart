import 'package:flutter/material.dart';

import '../course.dart';
import '../tuition_calculator.dart';

class CourseList extends StatelessWidget {
  final List<Course> courses;
  final double price;
  final ValueChanged<int> onRemove;

  const CourseList({
    super.key,
    required this.courses,
    required this.price,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (int i = 0; i < courses.length; i++) {
      final course = courses[i];
      final cost = calculateCourseCost(course, price);
      rows.add(
        Row(
          children: [
            Expanded(flex: 3, child: Text(course.name)),
            Expanded(flex: 2, child: Text('${course.credits} cr')),
            Expanded(flex: 3, child: Text('\$${cost.toStringAsFixed(2)}')),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => onRemove(i),
            ),
          ],
        ),
      );
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: rows.isEmpty
            ? const SizedBox(
                width: double.infinity,
                child: Text('No courses yet. Press a button below to add one.'),
              )
            : Column(children: rows),
      ),
    );
  }
}
