import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/expense.dart';
import 'providers/expense_provider.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ExpenseProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Modern Expense Tracker',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0B1020),
          primaryColor: const Color(0xFF6C63FF),
          fontFamily: 'Poppins',
        ),
        home: DashboardScreen(),
      ),
    );
  }
}
