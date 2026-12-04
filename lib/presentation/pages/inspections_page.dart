import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/inspection.dart';
import '../bloc/inspections/inspections_bloc.dart';
import '../bloc/inspections/inspections_event.dart';
import '../bloc/inspections/inspections_state.dart';
import '../widgets/risk_badge.dart';

class InspectionsPage extends StatelessWidget {
  const InspectionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Field Ops'),
        actions: [
          IconButton(
            tooltip: 'Atualizar',
            onPressed: () =>
                context.read<InspectionsBloc>().add(const InspectionsStarted()),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: BlocConsumer<InspectionsBloc, InspectionsState>(
        listener: (context, state) {
          if (state.message != null &&
              state.status != InspectionsStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message!)),
            );
          }
        },
        builder: (context, state) {
          if (state.status == InspectionsStatus.loading ||
              state.status == InspectionsStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == InspectionsStatus.failure) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(state.message ?? 'Falha ao carregar vistorias'),
              ),
            );
          }

          final pending =
              state.inspections.where((item) => !item.completed).length;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  '$pending vistoria(s) pendente(s) · demo Clean Architecture + BLoC',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: state.inspections.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = state.inspections[index];
                    return _InspectionCard(inspection: item);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InspectionCard extends StatelessWidget {
  const _InspectionCard({required this.inspection});

  final Inspection inspection;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    inspection.address,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                RiskBadge(level: inspection.riskLevel),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              inspection.neighborhood,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 10),
            Text(inspection.notes),
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(
                  inspection.completed
                      ? Icons.check_circle
                      : Icons.pending_actions,
                  size: 18,
                  color: inspection.completed
                      ? const Color(0xFF3D8B6E)
                      : scheme.primary,
                ),
                const SizedBox(width: 6),
                Text(inspection.completed ? 'Concluída' : 'Pendente'),
                const Spacer(),
                if (!inspection.completed)
                  FilledButton(
                    onPressed: () {
                      context.read<InspectionsBloc>().add(
                            InspectionCompleted(
                              id: inspection.id,
                              notes:
                                  '${inspection.notes} · tratado em campo.',
                            ),
                          );
                    },
                    child: const Text('Concluir'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
