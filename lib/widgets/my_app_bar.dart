import 'package:flutter/material.dart';

import 'app_colors.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Tuition Planner'),
      centerTitle: true,
      backgroundColor: navy,
      foregroundColor: Colors.white,
    );
  }
}
