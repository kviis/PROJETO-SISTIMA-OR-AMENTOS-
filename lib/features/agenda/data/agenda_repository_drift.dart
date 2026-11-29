import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/agenda_repository.dart';
import '../domain/agendamento.dart';

class AgendaRepositoryDrift implements AgendaRepository {
  AgendaRepositoryDrift(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Agendamento>> observarAPartirDe(DateTime desde) =>
      (_db.select(_db.agendamentos)
            ..where((a) => a.dataHora.isBiggerOrEqualValue(desde))
            ..orderBy([(a) => OrderingTerm.asc(a.dataHora)]))
          .watch();

  @override
  Future<int> salvar(Agendamento a) async {
    final dados = AgendamentosCompanion(
      clienteId: Value(a.clienteId),
      nome: Value(a.nome.trim()),
      local: Value(a.local.trim()),
      telefone: Value(a.telefone.trim()),
      dataHora: Value(a.dataHora),
      tipo: Value(a.tipo),
      observacoes: Value(a.observacoes.trim()),
      concluido: Value(a.concluido),
    );
    if (a.id == 0) return _db.into(_db.agendamentos).insert(dados);
    await (_db.update(_db.agendamentos)..where((t) => t.id.equals(a.id))).write(dados);
    return a.id;
  }

  @override
  Future<void> excluir(int id) => (_db.delete(_db.agendamentos)..where((a) => a.id.equals(id))).go();
}
