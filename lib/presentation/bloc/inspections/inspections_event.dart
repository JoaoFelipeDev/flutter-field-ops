import 'package:equatable/equatable.dart';

sealed class InspectionsEvent extends Equatable {
  const InspectionsEvent();

  @override
  List<Object?> get props => [];
}

final class InspectionsStarted extends InspectionsEvent {
  const InspectionsStarted();
}

final class InspectionCompleted extends InspectionsEvent {
  const InspectionCompleted({required this.id, required this.notes});

  final String id;
  final String notes;

  @override
  List<Object?> get props => [id, notes];
}
