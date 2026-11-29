import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../sync/sync_service.dart';

/// Banco de dados do app. Nos testes, sobrescreva com um banco em memória:
/// `ProviderScope(overrides: [databaseProvider.overrideWithValue(db)])`.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Sincronização (Fase 5). Troque [SyncDesativado] pela implementação real.
final syncServiceProvider = Provider<SyncService>((ref) => SyncDesativado());

/// "Agora" injetável, para testar regras que dependem da data.
final relogioProvider = Provider<DateTime Function()>((ref) => DateTime.now);
