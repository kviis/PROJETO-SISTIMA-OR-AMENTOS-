import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import 'data/orcamentos_repository_drift.dart';
import 'domain/orcamento.dart';
import 'domain/orcamentos_repository.dart';

final orcamentosRepositoryProvider = Provider<OrcamentosRepository>(
  (ref) => OrcamentosRepositoryDrift(ref.watch(databaseProvider)),
);

final orcamentosProvider = StreamProvider<List<OrcamentoDetalhado>>(
  (ref) => ref.watch(orcamentosRepositoryProvider).observarTodos(),
);

final orcamentoProvider = FutureProvider.autoDispose.family<OrcamentoDetalhado, int>(
  (ref, id) => ref.watch(orcamentosRepositoryProvider).buscar(id),
);
