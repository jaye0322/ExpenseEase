
import 'package:flutter/material.dart';

class ExpenseCategory {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'iconCodePoint': icon.codePoint,
      'iconFontFamily': icon.fontFamily,
      'colorValue': color.toARGB32(),
    };
  }

  factory ExpenseCategory.fromMap(Map<String, dynamic> map) {
   return ExpenseCategory(
  id: map['id']?.toString() ?? '',
  name: map['name']?.toString() ?? 'Others',
  icon: Icons.category,
  color: Color(
    (map['colorValue'] as num?)?.toInt() ?? 0xFF78909C,
  ),
);
  }
  static const List<ExpenseCategory> defaults = [
    ExpenseCategory(
      id: 'food',
      name: 'Food',
      icon: Icons.restaurant_rounded,
      color: Color(0xFFFFA726),
    ),
    ExpenseCategory(
      id: 'transport',
      name: 'Transportation',
      icon: Icons.directions_bus_rounded,
      color: Color(0xFF42A5F5),
    ),
    ExpenseCategory(
      id: 'bills',
      name: 'Bills',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFAB7AE0),
    ),
    ExpenseCategory(
      id: 'shopping',
      name: 'Shopping',
      icon: Icons.shopping_bag_rounded,
      color: Color(0xFFEC6F91),
    ),
    ExpenseCategory(
      id: 'entertainment',
      name: 'Entertainment',
      icon: Icons.movie_rounded,
      color: Color(0xFF26A69A),
    ),
    ExpenseCategory(
      id: 'health',
      name: 'Health',
      icon: Icons.favorite_rounded,
      color: Color(0xFFE57373),
    ),
    ExpenseCategory(
      id: 'education',
      name: 'Education',
      icon: Icons.school_rounded,
      color: Color(0xFF7986CB),
    ),
    ExpenseCategory(
      id: 'others',
      name: 'Others',
      icon: Icons.category_rounded,
      color: Color(0xFF78909C),
    ),
  ];
}
