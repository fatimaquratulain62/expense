import 'package:flutter/material.dart';

import '../widgets/metric_block.dart';

class OverviewCard extends StatelessWidget {
  const OverviewCard({
    required this.spent,
    required this.budget,
    required this.remaining,
    required this.spentRatio,
  });

  final double spent;
  final double budget;
  final double remaining;
  final double spentRatio;

  @override
  Widget build(BuildContext context) {
    final spentColor = spentRatio >= 0.8 ? const Color(0xFFDC2626) : const Color(0xFF0F766E);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F766E), Color(0xFF115E59)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F766E).withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.insights_rounded, color: Colors.white),
              ),
              const Spacer(),
              const Icon(Icons.trending_up_rounded, color: Colors.white70),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Monthly overview',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white70,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${spent.toStringAsFixed(2)} spent',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              minHeight: 10,
              value: spentRatio,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation<Color>(spentColor),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: MetricBlock(
                  label: 'Budget',
                  value: '\$${budget.toStringAsFixed(0)}',
                  valueColor: Colors.white,
                ),
              ),
              Expanded(
                child: MetricBlock(
                  label: 'Remaining',
                  value: '\$${remaining.toStringAsFixed(0)}',
                  valueColor: Colors.white,
                ),
              ),
              Expanded(
                child: MetricBlock(
                  label: 'Used',
                  value: '${(spentRatio * 100).toStringAsFixed(0)}%',
                  valueColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
