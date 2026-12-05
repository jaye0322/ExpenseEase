import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/budget.dart';

class BudgetService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _budgetCollection {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in.');
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('budgets');
  }

  String _budgetId(int month, int year) {
    return '${year}_${month.toString().padLeft(2, '0')}';
  }

  Future<void> saveBudget(Budget budget) async {
    await _budgetCollection.doc(budget.id).set(budget.toMap());
  }

  Future<Budget?> getBudget(int month, int year) async {
    final id = _budgetId(month, year);
    final doc = await _budgetCollection.doc(id).get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return Budget.fromMap(doc.data()!);
  }

  Future<List<Budget>> getBudgets() async {
    final snapshot = await _budgetCollection.get();

    return snapshot.docs.map((doc) => Budget.fromMap(doc.data())).toList();
  }

  Future<void> deleteBudget(int month, int year) async {
    final id = _budgetId(month, year);
    await _budgetCollection.doc(id).delete();
  }

  Stream<List<Budget>> watchBudgets() {
    return _budgetCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Budget.fromMap(doc.data())).toList();
    });
  }
}