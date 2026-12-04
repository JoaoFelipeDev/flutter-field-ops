import 'package:equatable/equatable.dart';

enum RiskLevel { low, medium, high, critical }

class Inspection extends Equatable {
  const Inspection({
    required this.id,
    required this.address,
    required this.neighborhood,
    required this.riskLevel,
    required this.notes,
    required this.inspectedAt,
    required this.completed,
  });

  final String id;
  final String address;
  final String neighborhood;
  final RiskLevel riskLevel;
  final String notes;
  final DateTime inspectedAt;
  final bool completed;

  Inspection copyWith({
    String? id,
    String? address,
    String? neighborhood,
    RiskLevel? riskLevel,
    String? notes,
    DateTime? inspectedAt,
    bool? completed,
  }) {
    return Inspection(
      id: id ?? this.id,
      address: address ?? this.address,
      neighborhood: neighborhood ?? this.neighborhood,
      riskLevel: riskLevel ?? this.riskLevel,
      notes: notes ?? this.notes,
      inspectedAt: inspectedAt ?? this.inspectedAt,
      completed: completed ?? this.completed,
    );
  }

  @override
  List<Object?> get props =>
      [id, address, neighborhood, riskLevel, notes, inspectedAt, completed];
}
