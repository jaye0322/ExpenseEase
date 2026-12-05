import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/expense.dart';

class ExpenseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _expenseCollection {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in.');
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('expenses');
  }

  Future<void> addExpense(Expense expense) async {
    await _expenseCollection.doc(expense.id).set(expense.toMap());
  }

  Future<void> updateExpense(Expense expense) async {
    await _expenseCollection.doc(expense.id).update(expense.toMap());
  }

  Future<void> deleteExpense(String expenseId) async {
    await _expenseCollection.doc(expenseId).delete();
  }

  Future<List<Expense>> getExpenses() async {
    final snapshot = await _expenseCollection.get();

    return snapshot.docs
        .map((doc) => Expense.fromMap(doc.data()))
        .toList();
  }

  Stream<List<Expense>> watchExpenses() {
    return _expenseCollection.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Expense.fromMap(doc.data()))
          .toList();
    });
  }
}