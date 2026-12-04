import 'package:bloc_test/bloc_test.dart';
import 'package:field_ops/domain/entities/inspection.dart';
import 'package:field_ops/domain/repositories/inspection_repository.dart';
import 'package:field_ops/domain/usecases/complete_inspection.dart';
import 'package:field_ops/domain/usecases/get_inspections.dart';
import 'package:field_ops/presentation/bloc/inspections/inspections_bloc.dart';
import 'package:field_ops/presentation/bloc/inspections/inspections_event.dart';
import 'package:field_ops/presentation/bloc/inspections/inspections_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements InspectionRepository {}

void main() {
  late _MockRepo repo;
  late InspectionsBloc bloc;

  final open = Inspection(
    id: 'insp-001',
    address: 'Rua A',
    neighborhood: 'Centro',
    riskLevel: RiskLevel.high,
    notes: 'foco',
    inspectedAt: DateTime(2026, 1, 1),
    completed: false,
  );

  setUp(() {
    repo = _MockRepo();
    bloc = InspectionsBloc(
      getInspections: GetInspections(repo),
      completeInspection: CompleteInspection(repo),
    );
  });

  tearDown(() => bloc.close());

  blocTest<InspectionsBloc, InspectionsState>(
    'loads inspections on start',
    build: () {
      when(() => repo.getInspections()).thenAnswer((_) async => [open]);
      return bloc;
    },
    act: (bloc) => bloc.add(const InspectionsStarted()),
    expect: () => [
      const InspectionsState(status: InspectionsStatus.loading),
      InspectionsState(
        status: InspectionsStatus.success,
        inspections: [open],
      ),
    ],
  );
}
