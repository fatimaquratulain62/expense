import 'package:flutter/foundation.dart';

import '../models/expense.dart';
import '../services/persistence_service.dart';

class BudgetController extends ChangeNotifier {
  BudgetController()
      : _monthlyBudget = 2500,
        _expenses = [],
        _isInitialized = false;

  double _monthlyBudget;
  final List<ExpenseItem> _expenses;
  bool _isInitialized;

  double get monthlyBudget => _monthlyBudget;

  List<ExpenseItem> get expenses {
    final items = [..._expenses];
    items.sort((left, right) => right.date.compareTo(left.date));
    return items;
  }

  double get spent => _expenses.fold(0, (sum, expense) => sum + expense.amount);

  double get remaining => (_monthlyBudget - spent).clamp(0, _monthlyBudget);

  double get spentRatio {
    if (_monthlyBudget <= 0) {
      return 0;
    }
    return (spent / _monthlyBudget).clamp(0, 1).toDouble();
  }

  Map<ExpenseCategory, double> get categoryTotals {
    final totals = <ExpenseCategory, double>{};
    for (final category in ExpenseCategory.values) {
      totals[category] = 0;
    }

    for (final expense in _expenses) {
      totals[expense.category] = (totals[expense.category] ?? 0) + expense.amount;
    }

    return totals;
  }

  /// Initialize controller with data from persistence layer
  Future<void> initialize() async {
    if (_isInitialized) return;
    
    try {
      // Load data from Hive
      _monthlyBudget = await PersistenceService.loadBudget();
      final loadedExpenses = await PersistenceService.loadExpenses();
      _expenses.addAll(loadedExpenses);
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      print('Failed to initialize from persistence: $e');
      // Continue with sample data if persistence fails
      _loadSampleData();
      _isInitialized = true;
      notifyListeners();
    }
  }

  /// Load sample/demo data
  void _loadSampleData() {
    _expenses.clear();
    _expenses.addAll([
      ExpenseItem(
        title: 'Groceries',
        amount: 84.30,
        category: ExpenseCategory.food,
        date: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      ExpenseItem(
        title: 'Metro card top-up',
        amount: 21.50,
        category: ExpenseCategory.transport,
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      ExpenseItem(
        title: 'Electric bill',
        amount: 126.75,
        category: ExpenseCategory.bills,
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
      ExpenseItem(
        title: 'Running shoes',
        amount: 59.99,
        category: ExpenseCategory.health,
        date: DateTime.now().subtract(const Duration(days: 4)),
      ),
    ]);
  }

  Future<void> addExpense(ExpenseItem expense) async {
    _expenses.insert(0, expense);
    await PersistenceService.saveExpense(expense);
    notifyListeners();
  }

  Future<void> removeExpense(ExpenseItem expense) async {
    _expenses.remove(expense);
    await PersistenceService.removeExpense(expense);
    notifyListeners();
  }

  Future<void> updateBudget(double budget) async {
    _monthlyBudget = budget;
    await PersistenceService.saveBudget(budget);
    notifyListeners();
  }
}
