import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import 'data/agenda_repository_drift.dart';
import 'domain/agenda_repository.dart';
import 'domain/agendamento.dart';

final agendaRepositoryProvider = Provider<AgendaRepository>(
  (ref) => AgendaRepositoryDrift(ref.watch(databaseProvider)),
);

/// Compromissos de hoje em diante.
final proximosCompromissosProvider = StreamProvider<List<Agendamento>>((ref) {
  final agora = ref.watch(relogioProvider)();
  final hoje = DateTime(agora.year, agora.month, agora.day);
  return ref.watch(agendaRepositoryProvider).observarAPartirDe(hoje);
});
