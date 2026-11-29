import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import 'data/servicos_repository_drift.dart';
import 'domain/servico.dart';
import 'domain/servicos_repository.dart';

final servicosRepositoryProvider = Provider<ServicosRepository>(
  (ref) => ServicosRepositoryDrift(ref.watch(databaseProvider)),
);

/// Catálogo completo (tela de preços).
final servicosProvider = StreamProvider<List<Servico>>((ref) => ref.watch(servicosRepositoryProvider).observarTodos());

/// Só os serviços disponíveis para novos orçamentos.
final servicosAtivosProvider = StreamProvider<List<Servico>>(
  (ref) => ref.watch(servicosRepositoryProvider).observarTodos(apenasAtivos: true),
);
