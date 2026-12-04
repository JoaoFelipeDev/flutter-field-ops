import '../models/inspection_model.dart';
import '../../domain/entities/inspection.dart';

abstract class InspectionLocalDataSource {
  Future<List<InspectionModel>> fetchAll();
  Future<InspectionModel> fetchById(String id);
  Future<InspectionModel> markCompleted(String id, {required String notes});
}

class InspectionLocalDataSourceImpl implements InspectionLocalDataSource {
  InspectionLocalDataSourceImpl() {
    _items = [
      InspectionModel(
        id: 'insp-001',
        address: 'Rua das Acácias, 120',
        neighborhood: 'Centro',
        riskLevel: RiskLevel.high,
        notes: 'Caixa d’água descoberta no quintal.',
        inspectedAt: DateTime.now().subtract(const Duration(hours: 5)),
        completed: false,
      ),
      InspectionModel(
        id: 'insp-002',
        address: 'Av. Brasil, 890',
        neighborhood: 'Jardim América',
        riskLevel: RiskLevel.medium,
        notes: 'Calha com acúmulo de folhas.',
        inspectedAt: DateTime.now().subtract(const Duration(days: 1)),
        completed: false,
      ),
      InspectionModel(
        id: 'insp-003',
        address: 'Travessa do Sol, 45',
        neighborhood: 'Vila Nova',
        riskLevel: RiskLevel.critical,
        notes: 'Pneus com água parada.',
        inspectedAt: DateTime.now().subtract(const Duration(days: 2)),
        completed: true,
      ),
      InspectionModel(
        id: 'insp-004',
        address: 'Rua São Pedro, 310',
        neighborhood: 'Industrial',
        riskLevel: RiskLevel.low,
        notes: 'Sem focos aparentes.',
        inspectedAt: DateTime.now().subtract(const Duration(days: 3)),
        completed: true,
      ),
    ];
  }

  late List<InspectionModel> _items;

  @override
  Future<List<InspectionModel>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_items);
  }

  @override
  Future<InspectionModel> fetchById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    return _items.firstWhere(
      (item) => item.id == id,
      orElse: () => throw StateError('Inspection $id not found'),
    );
  }

  @override
  Future<InspectionModel> markCompleted(
    String id, {
    required String notes,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 180));
    final index = _items.indexWhere((item) => item.id == id);
    if (index < 0) throw StateError('Inspection $id not found');
    final updated = InspectionModel.fromEntity(
      _items[index].copyWith(
        completed: true,
        notes: notes,
        inspectedAt: DateTime.now(),
      ),
    );
    _items[index] = updated;
    return updated;
  }
}
