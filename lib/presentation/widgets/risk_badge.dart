import 'package:flutter/material.dart';

import '../../domain/entities/inspection.dart';

class RiskBadge extends StatelessWidget {
  const RiskBadge({super.key, required this.level});

  final RiskLevel level;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (level) {
      RiskLevel.low => ('Baixo', const Color(0xFF3D8B6E)),
      RiskLevel.medium => ('Médio', const Color(0xFFC28B2E)),
      RiskLevel.high => ('Alto', const Color(0xFFC45C26)),
      RiskLevel.critical => ('Crítico', const Color(0xFFB42318)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
