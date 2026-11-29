import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import 'data/clientes_repository_drift.dart';
import 'domain/cliente.dart';
import 'domain/clientes_repository.dart';

final clientesRepositoryProvider = Provider<ClientesRepository>(
  (ref) => ClientesRepositoryDrift(ref.watch(databaseProvider)),
);

final clientesProvider = StreamProvider<List<Cliente>>((ref) => ref.watch(clientesRepositoryProvider).observarTodos());
