import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.actionColor,
  });

  final String title;
  final String actionLabel;
  final Color actionColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const Spacer(),
        Text(
          actionLabel,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: actionColor,
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}
