import '../../domain/entities/inspection.dart';

class InspectionModel extends Inspection {
  const InspectionModel({
    required super.id,
    required super.address,
    required super.neighborhood,
    required super.riskLevel,
    required super.notes,
    required super.inspectedAt,
    required super.completed,
  });

  factory InspectionModel.fromJson(Map<String, dynamic> json) {
    return InspectionModel(
      id: json['id'] as String,
      address: json['address'] as String,
      neighborhood: json['neighborhood'] as String,
      riskLevel: RiskLevel.values.byName(json['riskLevel'] as String),
      notes: json['notes'] as String? ?? '',
      inspectedAt: DateTime.parse(json['inspectedAt'] as String),
      completed: json['completed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'address': address,
        'neighborhood': neighborhood,
        'riskLevel': riskLevel.name,
        'notes': notes,
        'inspectedAt': inspectedAt.toIso8601String(),
        'completed': completed,
      };

  factory InspectionModel.fromEntity(Inspection entity) {
    return InspectionModel(
      id: entity.id,
      address: entity.address,
      neighborhood: entity.neighborhood,
      riskLevel: entity.riskLevel,
      notes: entity.notes,
      inspectedAt: entity.inspectedAt,
      completed: entity.completed,
    );
  }
}
