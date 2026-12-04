import 'package:field_ops/domain/entities/inspection.dart';
import 'package:field_ops/domain/repositories/inspection_repository.dart';
import 'package:field_ops/domain/usecases/get_inspections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements InspectionRepository {}

void main() {
  test('GetInspections returns repository data', () async {
    final repo = _MockRepo();
    final useCase = GetInspections(repo);
    final sample = [
      Inspection(
        id: '1',
        address: 'Rua A',
        neighborhood: 'Centro',
        riskLevel: RiskLevel.low,
        notes: 'ok',
        inspectedAt: DateTime(2026, 1, 1),
        completed: false,
      ),
    ];

    when(() => repo.getInspections()).thenAnswer((_) async => sample);

    final result = await useCase();

    expect(result, sample);
    verify(() => repo.getInspections()).called(1);
  });
}
