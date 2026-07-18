import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

import 'theme/app_theme.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Expense Tracker',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
