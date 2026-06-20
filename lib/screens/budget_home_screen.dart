import 'package:flutter/material.dart';

import '../controllers/budget_controller.dart';
import '../models/expense.dart';
import '../screens/add_expense_sheet.dart';
import '../screens/budget_settings_sheet.dart';
import '../widgets/category_progress_tile.dart';
import '../widgets/empty_states.dart';
import '../widgets/overview_card.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/section_header.dart';
import '../widgets/transaction_tile.dart';

class BudgetHomePage extends StatefulWidget {
  const BudgetHomePage({super.key});

  @override
  State<BudgetHomePage> createState() => _BudgetHomePageState();
}

class _BudgetHomePageState extends State<BudgetHomePage> {
  late final BudgetController _controller;
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _controller = BudgetController();
    _initializeController();
  }

  Future<void> _initializeController() async {
    await _controller.initialize();
    if (mounted) {
      setState(() {
        _isInitializing = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _showExpenseSheet() async {
    final expense = await showAddExpenseSheet(context);
    if (expense != null && mounted) {
      await _controller.addExpense(expense);
    }
  }

  Future<void> _showBudgetSheet() async {
    final updatedBudget = await showBudgetSettingsSheet(context, _controller.monthlyBudget);
    if (updatedBudget != null && mounted) {
      await _controller.updateBudget(updatedBudget);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isInitializing) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Loading your budget...',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final topCategories = _controller.categoryTotals.entries.toList()
          ..sort((left, right) => right.value.compareTo(left.value));

        return Scaffold(
          body: SafeArea(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFEFFAF8), Color(0xFFF5F7FB), Color(0xFFFDFDFE)],
                ),
              ),
              child: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    titleSpacing: 20,
                    toolbarHeight: 78,
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Budget Tracker',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        Text(
                          'Track spending with clarity',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.grey.shade700,
                              ),
                        ),
                      ],
                    ),
                    actions: [
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: IconButton.filledTonal(
                          onPressed: _showBudgetSheet,
                          icon: const Icon(Icons.tune_rounded),
                        ),
                      ),
                    ],
                    backgroundColor: Colors.transparent,
                    flexibleSpace: const SizedBox.shrink(),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate(
                        [
                          OverviewCard(
                            spent: _controller.spent,
                            budget: _controller.monthlyBudget,
                            remaining: _controller.remaining,
                            spentRatio: _controller.spentRatio,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: QuickActionCard(
                                  title: 'Add expense',
                                  subtitle: 'Log spending instantly',
                                  icon: Icons.add_circle_rounded,
                                  color: const Color(0xFF0F766E),
                                  onTap: _showExpenseSheet,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: QuickActionCard(
                                  title: 'Update budget',
                                  subtitle: 'Adjust monthly limit',
                                  icon: Icons.account_balance_wallet_rounded,
                                  color: const Color(0xFF2563EB),
                                  onTap: _showBudgetSheet,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SectionHeader(
                            title: 'Spending by category',
                            actionLabel: 'Live',
                            actionColor: const Color(0xFF10B981),
                          ),
                          const SizedBox(height: 12),
                          ...topCategories
                              .where((entry) => entry.value > 0)
                              .map((entry) => Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: CategoryProgressTile(
                                      category: entry.key,
                                      amount: entry.value,
                                      budget: _controller.monthlyBudget,
                                    ),
                                  )),
                          if (topCategories.every((entry) => entry.value == 0))
                            const EmptyCategoryState(),
                          const SizedBox(height: 16),
                          SectionHeader(
                            title: 'Recent transactions',
                            actionLabel: '${_controller.expenses.length} items',
                            actionColor: const Color(0xFF475569),
                          ),
                          const SizedBox(height: 12),
                          if (_controller.expenses.isEmpty)
                            const EmptyTransactionsState()
                          else
                            ..._controller.expenses.map(
                              (expense) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Dismissible(
                                  key: ValueKey('${expense.title}-${expense.date.toIso8601String()}'),
                                  direction: DismissDirection.endToStart,
                                  background: Container(
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.only(right: 20),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFEE2E2),
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    child: const Icon(Icons.delete_rounded, color: Color(0xFFDC2626)),
                                  ),
                                  onDismissed: (_) async => await _controller.removeExpense(expense),
                                  child: TransactionTile(expense: expense),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _showExpenseSheet,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add expense'),
          ),
        );
      },
    );
  }
}
