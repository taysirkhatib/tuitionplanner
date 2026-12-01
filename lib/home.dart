import 'package:flutter/material.dart';

import 'course.dart';
import 'tuition_calculator.dart';
import 'widgets/action_buttons.dart';
import 'widgets/course_list.dart';
import 'widgets/input_bars.dart';
import 'widgets/my_app_bar.dart';
import 'widgets/results_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Course> courses = [];
  double price = 0;
  double aidPercent = 0;
  double budget = 0;
  bool showResult = false;
  double beforeAid = 0;
  double aid = 0;
  double afterAid = 0;
  String hint = '';

  void addCourse(int credits) {
    setState(() {
      courses.add(Course('Course ${courses.length + 1}', credits));
      showResult = false;
    });
  }

  void removeCourse(int index) {
    setState(() {
      courses.removeAt(index);
      showResult = false;
    });
  }

  void updateInput(VoidCallback update) {
    setState(() {
      update();
      showResult = false;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void calculate() {
    if (price == 0) {
      showMessage('Please enter the price per credit.');
      return;
    }
    if (courses.isEmpty) {
      showMessage('Please add at least one course.');
      return;
    }

    final percent = aidPercent > 100 ? 100.0 : aidPercent;

    setState(() {
      beforeAid = calculateBeforeAid(courses, price);
      aid = calculateAid(beforeAid, percent);
      afterAid = calculateAfterAid(beforeAid, aid);
      hint = budgetHint(afterAid, budget, price, percent);
      showResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MyAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            InputBars(
              onPriceChanged: (value) => updateInput(() => price = value),
              onAidChanged: (value) => updateInput(() => aidPercent = value),
              onBudgetChanged: (value) => updateInput(() => budget = value),
            ),
            CourseList(courses: courses, price: price, onRemove: removeCourse),
            const SizedBox(height: 12),
            ActionButtons(onAddCourse: addCourse, onCalculate: calculate),
            const SizedBox(height: 16),
            if (showResult)
              ResultsBar(beforeAid: beforeAid, aid: aid, afterAid: afterAid, hint: hint),
          ],
        ),
      ),
    );
  }
}
