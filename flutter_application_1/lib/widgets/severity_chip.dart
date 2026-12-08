//a label gor showing he high low and medium status alers 

import 'package:flutter/material.dart';

class SeverityChip extends StatelessWidget {
  final String severity;

  const SeverityChip({
    super.key,
    required this.severity,
  });

  @override
  Widget build(BuildContext context) {
    final normalized = severity.toLowerCase();

    Color foreground;
    Color background;

    switch (normalized) {
      case 'high':
        foreground = const Color(0xFFDC2626);
        background = const Color(0xFFFEE2E2);
        break;
      case 'medium':
        foreground = const Color(0xFFD97706);
        background = const Color(0xFFFEF3C7);
        break;
      case 'low':
        foreground = const Color(0xFF059669);
        background = const Color(0xFFD1FAE5);
        break;
      default:
        foreground = Colors.grey;
        background = Colors.grey.shade200;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        severity,
        style: TextStyle(
          color: foreground,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
