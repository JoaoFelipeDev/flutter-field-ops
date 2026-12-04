import 'package:equatable/equatable.dart';

import '../../../domain/entities/inspection.dart';

enum InspectionsStatus { initial, loading, success, failure }

class InspectionsState extends Equatable {
  const InspectionsState({
    this.status = InspectionsStatus.initial,
    this.inspections = const [],
    this.message,
  });

  final InspectionsStatus status;
  final List<Inspection> inspections;
  final String? message;

  InspectionsState copyWith({
    InspectionsStatus? status,
    List<Inspection>? inspections,
    String? message,
  }) {
    return InspectionsState(
      status: status ?? this.status,
      inspections: inspections ?? this.inspections,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, inspections, message];
}
