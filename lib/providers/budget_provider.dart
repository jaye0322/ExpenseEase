import 'package:flutter/material.dart';

import '../models/budget.dart';
import '../services/budget_service.dart';

class BudgetProvider extends ChangeNotifier {
  final BudgetService _budgetService = BudgetService();

  final Map<String, Budget> _budgets = {};
  bool _isLoading = false;
  String? _errorMessage;

  List<Budget> get budgets => List.unmodifiable(_budgets.values);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Budget? get currentBudget {
    final now = DateTime.now();
    return getBudgetForMonth(now.month, now.year);
  }

  Budget? getBudgetForMonth(int month, int year) {
    final id = '${year}_${month.toString().padLeft(2, '0')}';
    return _budgets[id];
  }

  Future<void> loadBudgets() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final loadedBudgets = await _budgetService.getBudgets();

      _budgets.clear();
      for (final budget in loadedBudgets) {
        _budgets[budget.id] = budget;
      }
    } catch (e) {
      _errorMessage = 'Unable to load budgets.';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> setBudget(double amount, {int? month, int? year}) async {
    final now = DateTime.now();
    final selectedMonth = month ?? now.month;
    final selectedYear = year ?? now.year;
    final id = '${selectedYear}_${selectedMonth.toString().padLeft(2, '0')}';

    final budget = Budget(
      id: id,
      amount: amount,
      month: selectedMonth,
      year: selectedYear,
      updatedAt: now,
    );

    try {
      await _budgetService.saveBudget(budget);
      _budgets[id] = budget;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Unable to save budget.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteBudget(int month, int year) async {
    final id = '${year}_${month.toString().padLeft(2, '0')}';

    try {
      await _budgetService.deleteBudget(month, year);
      _budgets.remove(id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Unable to delete budget.';
      notifyListeners();
      return false;
    }
  }

  double getBudgetProgress(double monthlyExpenses) {
    final budget = currentBudget;
    if (budget == null || budget.amount <= 0) return 0.0;

    return (monthlyExpenses / budget.amount).clamp(0.0, 1.0);
  }

  double getRemainingBudget(double monthlyExpenses) {
    final budget = currentBudget;
    if (budget == null) return 0.0;

    return budget.amount - monthlyExpenses;
  }

  bool isOverBudget(double monthlyExpenses) {
    final budget = currentBudget;
    if (budget == null) return false;

    return monthlyExpenses > budget.amount;
  }

  void setBudgets(List<Budget> budgets) {
    _budgets.clear();

    for (final budget in budgets) {
      _budgets[budget.id] = budget;
    }

    notifyListeners();
  }

  void clearBudgets() {
    _budgets.clear();
    notifyListeners();
  }
}