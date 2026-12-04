import '../entities/inspection.dart';
import '../repositories/inspection_repository.dart';

class CompleteInspection {
  const CompleteInspection(this._repository);

  final InspectionRepository _repository;

  Future<Inspection> call(String id, {required String notes}) {
    return _repository.completeInspection(id, notes: notes);
  }
}
