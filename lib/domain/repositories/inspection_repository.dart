import '../entities/inspection.dart';

abstract class InspectionRepository {
  Future<List<Inspection>> getInspections();
  Future<Inspection> getInspectionById(String id);
  Future<Inspection> completeInspection(String id, {required String notes});
}
