import 'package:flutter/material.dart';

enum ExpenseCategory { food, transport, shopping, bills, health, savings }

extension ExpenseCategoryX on ExpenseCategory {
  String get label {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.transport:
        return 'Transport';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.bills:
        return 'Bills';
      case ExpenseCategory.health:
        return 'Health';
      case ExpenseCategory.savings:
        return 'Savings';
    }
  }

  IconData get icon {
    switch (this) {
      case ExpenseCategory.food:
        return Icons.restaurant_rounded;
      case ExpenseCategory.transport:
        return Icons.directions_car_rounded;
      case ExpenseCategory.shopping:
        return Icons.shopping_bag_rounded;
      case ExpenseCategory.bills:
        return Icons.receipt_long_rounded;
      case ExpenseCategory.health:
        return Icons.favorite_rounded;
      case ExpenseCategory.savings:
        return Icons.savings_rounded;
    }
  }

  Color get color {
    switch (this) {
      case ExpenseCategory.food:
        return const Color(0xFFF97316);
      case ExpenseCategory.transport:
        return const Color(0xFF2563EB);
      case ExpenseCategory.shopping:
        return const Color(0xFF8B5CF6);
      case ExpenseCategory.bills:
        return const Color(0xFF0EA5E9);
      case ExpenseCategory.health:
        return const Color(0xFFEF4444);
      case ExpenseCategory.savings:
        return const Color(0xFF10B981);
    }
  }
}

class ExpenseItem {
  ExpenseItem({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;
}
