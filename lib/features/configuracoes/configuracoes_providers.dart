import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import 'data/prestador_repository_drift.dart';
import 'domain/prestador.dart';
import 'domain/prestador_repository.dart';

final prestadorRepositoryProvider = Provider<PrestadorRepository>(
  (ref) => PrestadorRepositoryDrift(ref.watch(databaseProvider)),
);

final prestadorProvider = FutureProvider<Prestador>((ref) => ref.watch(prestadorRepositoryProvider).carregar());
