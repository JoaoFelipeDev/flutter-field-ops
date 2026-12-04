import '../entities/inspection.dart';
import '../repositories/inspection_repository.dart';

class GetInspections {
  const GetInspections(this._repository);

  final InspectionRepository _repository;

  Future<List<Inspection>> call() => _repository.getInspections();
}
