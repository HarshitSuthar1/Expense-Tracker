import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'dart:math';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [
    Expense(
        id: 'e1',
        title: 'Burger',
        amount: 250,
        date: DateTime.now().subtract(const Duration(days: 1)),
        category: Category.food),
    Expense(
        id: 'e2',
        title: 'Flight',
        amount: 5000,
        date: DateTime.now().subtract(const Duration(days: 10)),
        category: Category.travel),
    Expense(
        id: 'e3',
        title: 'New Shoes',
        amount: 3200,
        date: DateTime.now().subtract(const Duration(days: 4)),
        category: Category.shopping),
    Expense(
        id: 'e4',
        title: 'Electricity Bill',
        amount: 1200,
        date: DateTime.now().subtract(const Duration(days: 2)),
        category: Category.bills),
  ];

  List<Expense> get expenses => [..._expenses];

  void addExpense(String title, double amount, Category category) {
    final newExp = Expense(
      id: 'e${Random().nextInt(99999)}',
      title: title,
      amount: amount,
      date: DateTime.now(),
      category: category,
    );
    _expenses.insert(0, newExp);
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  double totalExpense() {
    return _expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  Map<Category, double> categoryTotals() {
    final Map<Category, double> map = {
      Category.food: 0,
      Category.travel: 0,
      Category.shopping: 0,
      Category.bills: 0,
    };
    for (var e in _expenses) {
      map[e.category] = (map[e.category] ?? 0) + e.amount;
    }
    return map;
  }
}
