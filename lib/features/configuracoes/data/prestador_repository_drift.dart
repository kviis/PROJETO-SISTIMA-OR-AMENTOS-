import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/prestador.dart';
import '../domain/prestador_repository.dart';

class PrestadorRepositoryDrift implements PrestadorRepository {
  PrestadorRepositoryDrift(this._db);

  final AppDatabase _db;

  @override
  Future<Prestador> carregar() async =>
      await (_db.select(_db.configuracoes)..where((c) => c.id.equals(1))).getSingleOrNull() ?? const Prestador();

  @override
  Future<void> salvar(Prestador p) => _db
      .into(_db.configuracoes)
      .insertOnConflictUpdate(
        ConfiguracoesCompanion(
          id: const Value(1),
          nomePrestador: Value(p.nomePrestador.trim()),
          documento: Value(p.documento.trim()),
          telefone: Value(p.telefone.trim()),
          email: Value(p.email.trim()),
          logo: Value(p.logo),
          assinatura: Value(p.assinatura),
        ),
      );
}
