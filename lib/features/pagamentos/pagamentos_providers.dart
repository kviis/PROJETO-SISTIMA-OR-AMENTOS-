import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import 'data/pagamentos_repository_drift.dart';
import 'domain/pagamento.dart';
import 'domain/pagamentos_repository.dart';

final pagamentosRepositoryProvider = Provider<PagamentosRepository>(
  (ref) => PagamentosRepositoryDrift(ref.watch(databaseProvider)),
);

final pagamentosProvider = StreamProvider<List<Pagamento>>(
  (ref) => ref.watch(pagamentosRepositoryProvider).observarTodos(),
);

final pagamentosDoOrcamentoProvider = StreamProvider.autoDispose.family<List<Pagamento>, int>(
  (ref, orcamentoId) => ref.watch(pagamentosRepositoryProvider).observarDoOrcamento(orcamentoId),
);

final custosProvider = StreamProvider<List<Custo>>((ref) => ref.watch(pagamentosRepositoryProvider).observarCustos());
