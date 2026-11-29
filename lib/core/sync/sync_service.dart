/// Sincronização entre aparelhos (Fase 5).
///
/// O app funciona offline com o banco local. Na Fase 5, uma implementação
/// real (ex.: Supabase ou Firebase) envia e recebe as alterações quando
/// houver internet. As telas e repositórios não precisam mudar: basta trocar
/// a implementação no provider `syncServiceProvider`.
abstract interface class SyncService {
  /// Envia alterações locais e baixa as remotas.
  Future<void> sincronizar();

  /// Data da última sincronização bem-sucedida, ou null se nunca sincronizou.
  DateTime? get ultimaSincronizacao;
}

/// Implementação vazia usada até a Fase 5.
class SyncDesativado implements SyncService {
  @override
  Future<void> sincronizar() async {}

  @override
  DateTime? get ultimaSincronizacao => null;
}
