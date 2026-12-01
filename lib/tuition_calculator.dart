import 'course.dart';

double calculateCourseCost(Course course, double price) {
  return course.credits * price;
}

double calculateBeforeAid(List<Course> courses, double price) {
  int totalCredits = 0;
  for (final course in courses) {
    totalCredits += course.credits;
  }
  return totalCredits * price;
}

double calculateAid(double beforeAid, double percent) {
  return beforeAid * percent / 100;
}

double calculateAfterAid(double beforeAid, double aid) {
  return beforeAid - aid;
}

String budgetHint(
  double afterAid,
  double budget,
  double price,
  double percent,
) {
  if (budget == 0) {
    return 'Enter your budget to get a hint.';
  }
  if (afterAid > budget) {
    final over = afterAid - budget;
    return 'Over budget by \$${over.toStringAsFixed(2)}. Try removing a course.';
  }

  final left = budget - afterAid;
  final priceOfThreeCredits = price * (100 - percent) / 100 * 3;
  int moreCourses = 0;
  if (priceOfThreeCredits > 0) {
    moreCourses = (left / priceOfThreeCredits).floor();
  }
  return 'Within budget. \$${left.toStringAsFixed(2)} left: '
      'room for $moreCourses more 3-credit course(s).';
}
