import 'package:flutter/material.dart';

import '../models/category.dart';

class CategoryProvider extends ChangeNotifier {
  List<ExpenseCategory> _categories = ExpenseCategory.defaults;

  List<ExpenseCategory> get categories => List.unmodifiable(_categories);

  ExpenseCategory? getCategoryById(String id) {
    try {
      return _categories.firstWhere((category) => category.id == id);
    } catch (_) {
      return null;
    }
  }

  void addCategory(ExpenseCategory category) {
    final exists = _categories.any(
      (item) => item.id == category.id || item.name.toLowerCase() == category.name.toLowerCase(),
    );

    if (exists) return;

    _categories = [..._categories, category];
    notifyListeners();
  }

  void updateCategory(ExpenseCategory updatedCategory) {
    final index = _categories.indexWhere(
      (category) => category.id == updatedCategory.id,
    );

    if (index == -1) return;

    _categories[index] = updatedCategory;
    notifyListeners();
  }

  void deleteCategory(String id) {
    if (ExpenseCategory.defaults.any((category) => category.id == id)) {
      return;
    }

    _categories.removeWhere((category) => category.id == id);
    notifyListeners();
  }

  void resetCategories() {
    _categories = ExpenseCategory.defaults;
    notifyListeners();
  }
}