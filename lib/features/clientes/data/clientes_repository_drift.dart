import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../domain/cliente.dart';
import '../domain/clientes_repository.dart';

class ClientesRepositoryDrift implements ClientesRepository {
  ClientesRepositoryDrift(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Cliente>> observarTodos() =>
      (_db.select(_db.clientes)..orderBy([(c) => OrderingTerm.asc(c.nome)])).watch();

  @override
  Future<int> salvar(Cliente c) async {
    final dados = ClientesCompanion(
      nome: Value(c.nome.trim()),
      tipo: Value(c.tipo),
      telefone: Value(c.telefone.trim()),
      endereco: Value(c.endereco.trim()),
      observacoes: Value(c.observacoes.trim()),
    );
    if (c.novo) return _db.into(_db.clientes).insert(dados);
    await (_db.update(_db.clientes)..where((t) => t.id.equals(c.id))).write(dados);
    return c.id;
  }

  @override
  Future<void> excluir(int id) async {
    final usados = await (_db.select(_db.orcamentos)..where((o) => o.clienteId.equals(id))).get();
    if (usados.isNotEmpty) {
      throw const AppException('Este cliente tem orçamentos e não pode ser excluído.');
    }
    await (_db.delete(_db.clientes)..where((c) => c.id.equals(id))).go();
  }
}
