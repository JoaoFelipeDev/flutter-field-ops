import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/complete_inspection.dart';
import '../../../domain/usecases/get_inspections.dart';
import 'inspections_event.dart';
import 'inspections_state.dart';

class InspectionsBloc extends Bloc<InspectionsEvent, InspectionsState> {
  InspectionsBloc({
    required GetInspections getInspections,
    required CompleteInspection completeInspection,
  })  : _getInspections = getInspections,
        _completeInspection = completeInspection,
        super(const InspectionsState()) {
    on<InspectionsStarted>(_onStarted);
    on<InspectionCompleted>(_onCompleted);
  }

  final GetInspections _getInspections;
  final CompleteInspection _completeInspection;

  Future<void> _onStarted(
    InspectionsStarted event,
    Emitter<InspectionsState> emit,
  ) async {
    emit(state.copyWith(status: InspectionsStatus.loading));
    try {
      final items = await _getInspections();
      emit(
        state.copyWith(
          status: InspectionsStatus.success,
          inspections: items,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: InspectionsStatus.failure,
          message: error.toString(),
        ),
      );
    }
  }

  Future<void> _onCompleted(
    InspectionCompleted event,
    Emitter<InspectionsState> emit,
  ) async {
    try {
      final updated = await _completeInspection(
        event.id,
        notes: event.notes,
      );
      final next = state.inspections
          .map((item) => item.id == updated.id ? updated : item)
          .toList(growable: false);
      emit(
        state.copyWith(
          status: InspectionsStatus.success,
          inspections: next,
          message: 'Vistoria ${updated.id} concluída',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: InspectionsStatus.failure,
          message: error.toString(),
        ),
      );
    }
  }
}
