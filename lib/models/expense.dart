
class Expense {
  final String id;
  final String title;
  final double amount;
  final String categoryId;
  final String categoryName;
  final DateTime date;
  final String? notes;

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.categoryId,
    required this.categoryName,
    required this.date,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id']?.toString() ?? '',
      title: map['title'] ?? '',
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      categoryId: map['categoryId']?.toString() ?? '',
      categoryName: map['categoryName'] ?? 'Others',
      date: map['date'] is DateTime
          ? map['date']
          : DateTime.tryParse(map['date']?.toString() ?? '') ??
              DateTime.now(),
      notes: map['notes']?.toString(),
    );
  }

  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    String? categoryId,
    String? categoryName,
    DateTime? date,
    String? notes,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }
}
