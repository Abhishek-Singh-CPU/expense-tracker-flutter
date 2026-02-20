import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseProvider with ChangeNotifier {
  final List<Expense> _expenses = [];

  List<Expense> get expenses => _expenses;

  void addExpense(String title, double amount) {
    _expenses.add(Expense(title: title, amount: amount));
    notifyListeners();
  }
}
