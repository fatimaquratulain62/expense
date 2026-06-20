import 'package:hive_flutter/hive_flutter.dart';

import '../models/expense.dart';

class PersistenceService {
  static const String expensesBoxName = 'expenses';
  static const String budgetBoxName = 'budget';
  static const String budgetKey = 'monthly_budget';
  
  static late Box<Map> _expensesBox;
  static late Box<double> _budgetBox;
  
  /// Initialize Hive and open boxes
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register Hive adapters if needed for complex types
    // For now, we'll serialize ExpenseItem to Map manually
    
    _expensesBox = await Hive.openBox<Map>(expensesBoxName);
    _budgetBox = await Hive.openBox<double>(budgetBoxName);
  }
  
  /// Save a single expense
  static Future<void> saveExpense(ExpenseItem expense) async {
    final key = '${expense.title}-${expense.date.toIso8601String()}';
    final data = _expenseToMap(expense);
    await _expensesBox.put(key, data);
  }
  
  /// Remove an expense
  static Future<void> removeExpense(ExpenseItem expense) async {
    final key = '${expense.title}-${expense.date.toIso8601String()}';
    await _expensesBox.delete(key);
  }
  
  /// Load all expenses
  static Future<List<ExpenseItem>> loadExpenses() async {
    final expenses = <ExpenseItem>[];
    
    for (final value in _expensesBox.values) {
      try {
        expenses.add(_mapToExpense(value));
      } catch (e) {
        // Log and skip corrupted entries
        print('Failed to load expense: $e');
      }
    }
    
    // Sort by date descending
    expenses.sort((a, b) => b.date.compareTo(a.date));
    return expenses;
  }
  
  /// Save monthly budget
  static Future<void> saveBudget(double budget) async {
    await _budgetBox.put(budgetKey, budget);
  }
  
  /// Load monthly budget (default to 2500 if not set)
  static Future<double> loadBudget() async {
    return _budgetBox.get(budgetKey, defaultValue: 2500.0) ?? 2500.0;
  }
  
  /// Clear all data
  static Future<void> clearAll() async {
    await _expensesBox.clear();
    await _budgetBox.clear();
  }
  
  /// Convert ExpenseItem to Map for Hive storage
  static Map<String, dynamic> _expenseToMap(ExpenseItem expense) {
    return {
      'title': expense.title,
      'amount': expense.amount,
      'category': expense.category.name,
      'date': expense.date.toIso8601String(),
    };
  }
  
  /// Convert Map back to ExpenseItem
  static ExpenseItem _mapToExpense(Map data) {
    return ExpenseItem(
      title: data['title'] as String,
      amount: (data['amount'] as num).toDouble(),
      category: ExpenseCategory.values.firstWhere(
        (cat) => cat.name == data['category'],
        orElse: () => ExpenseCategory.food,
      ),
      date: DateTime.parse(data['date'] as String),
    );
  }
}
