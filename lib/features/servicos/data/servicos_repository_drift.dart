import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/servico.dart';
import '../domain/servicos_repository.dart';

class ServicosRepositoryDrift implements ServicosRepository {
  ServicosRepositoryDrift(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Servico>> observarTodos({bool apenasAtivos = false}) {
    final q = _db.select(_db.servicos)..orderBy([(s) => OrderingTerm.asc(s.categoria), (s) => OrderingTerm.asc(s.id)]);
    if (apenasAtivos) q.where((s) => s.ativo.equals(true));
    return q.watch();
  }

  @override
  Future<int> salvar(Servico s) async {
    final dados = ServicosCompanion(
      nome: Value(s.nome.trim()),
      categoria: Value(s.categoria),
      descricao: Value(s.descricao.trim()),
      precoM2: Value(s.precoM2),
      ativo: Value(s.ativo),
    );
    if (s.id == 0) return _db.into(_db.servicos).insert(dados);
    await (_db.update(_db.servicos)..where((t) => t.id.equals(s.id))).write(dados);
    return s.id;
  }
}
