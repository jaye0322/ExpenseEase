import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../services/expense_service.dart';

class ExpenseProvider extends ChangeNotifier {
  final ExpenseService _expenseService = ExpenseService();

  List<Expense> _expenses = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Expense> get expenses => List.unmodifiable(_expenses);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  double get totalExpenses {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  int get totalTransactions => _expenses.length;

  double get todayExpenses {
    final now = DateTime.now();

    return _expenses
        .where((expense) =>
            expense.date.year == now.year &&
            expense.date.month == now.month &&
            expense.date.day == now.day)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }

  double get monthlyExpenses {
    final now = DateTime.now();

    return _expenses
        .where((expense) =>
            expense.date.year == now.year &&
            expense.date.month == now.month)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }

  List<Expense> get recentExpenses {
    final sorted = [..._expenses];
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(5).toList();
  }

  List<Expense> get sortedExpenses {
    final sorted = [..._expenses];
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted;
  }

  double expensesByCategory(String categoryId) {
    return _expenses
        .where((expense) => expense.categoryId == categoryId)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }

  Future<void> loadExpenses() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _expenseService.getExpenses();
      _expenses.sort((a, b) => b.date.compareTo(a.date));
    } catch (e) {
      _errorMessage = 'Unable to load expenses.';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addExpense(Expense expense) async {
    try {
      await _expenseService.addExpense(expense);
      _expenses.add(expense);
      _expenses.sort((a, b) => b.date.compareTo(a.date));
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Unable to save expense.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateExpense(Expense expense) async {
    try {
      await _expenseService.updateExpense(expense);

      final index = _expenses.indexWhere((item) => item.id == expense.id);
      if (index != -1) {
        _expenses[index] = expense;
        _expenses.sort((a, b) => b.date.compareTo(a.date));
      }

      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Unable to update expense.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteExpense(String id) async {
    try {
      await _expenseService.deleteExpense(id);
      _expenses.removeWhere((expense) => expense.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Unable to delete expense.';
      notifyListeners();
      return false;
    }
  }

  void setExpenses(List<Expense> expenses) {
    _expenses = [...expenses];
    _expenses.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  void clearExpenses() {
    _expenses.clear();
    notifyListeners();
  }
}