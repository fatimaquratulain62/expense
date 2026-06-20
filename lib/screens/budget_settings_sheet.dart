import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<double?> showBudgetSettingsSheet(BuildContext context, double currentBudget) {
  return showModalBottomSheet<double>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return _BudgetSettingsSheetContent(currentBudget: currentBudget);
    },
  );
}

class _BudgetSettingsSheetContent extends StatefulWidget {
  const _BudgetSettingsSheetContent({required this.currentBudget});

  final double currentBudget;

  @override
  State<_BudgetSettingsSheetContent> createState() => _BudgetSettingsSheetContentState();
}

class _BudgetSettingsSheetContentState extends State<_BudgetSettingsSheetContent> {
  late final TextEditingController budgetController;

  @override
  void initState() {
    super.initState();
    budgetController = TextEditingController(text: widget.currentBudget.toStringAsFixed(0));
  }

  @override
  void dispose() {
    budgetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF5F7FB),
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 48,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Set monthly budget',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: budgetController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            decoration: const InputDecoration(
              labelText: 'Budget amount',
              prefixText: '\$',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                final budget = double.tryParse(budgetController.text.trim()) ?? 0;
                if (budget <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter a valid budget amount.')),
                  );
                  return;
                }
                Navigator.of(context).pop(budget);
              },
              child: const Text('Update budget'),
            ),
          ),
        ],
      ),
    );
  }
}
