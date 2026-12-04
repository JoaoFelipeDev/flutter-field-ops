import '../../domain/entities/inspection.dart';
import '../../domain/repositories/inspection_repository.dart';
import '../datasources/inspection_local_datasource.dart';

class InspectionRepositoryImpl implements InspectionRepository {
  const InspectionRepositoryImpl(this._local);

  final InspectionLocalDataSource _local;

  @override
  Future<List<Inspection>> getInspections() => _local.fetchAll();

  @override
  Future<Inspection> getInspectionById(String id) => _local.fetchById(id);

  @override
  Future<Inspection> completeInspection(String id, {required String notes}) {
    return _local.markCompleted(id, notes: notes);
  }
}
