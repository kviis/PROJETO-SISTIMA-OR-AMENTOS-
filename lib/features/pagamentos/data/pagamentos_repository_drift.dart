import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/pagamento.dart';
import '../domain/pagamentos_repository.dart';

class PagamentosRepositoryDrift implements PagamentosRepository {
  PagamentosRepositoryDrift(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Pagamento>> observarTodos() =>
      (_db.select(_db.pagamentos)..orderBy([(p) => OrderingTerm.asc(p.vencimento)])).watch();

  @override
  Stream<List<Pagamento>> observarDoOrcamento(int orcamentoId) =>
      (_db.select(_db.pagamentos)
            ..where((p) => p.orcamentoId.equals(orcamentoId))
            ..orderBy([(p) => OrderingTerm.asc(p.numeroParcela)]))
          .watch();

  @override
  Future<void> definirParcelas(int orcamentoId, List<Pagamento> parcelas) => _db.transaction(() async {
    await (_db.delete(_db.pagamentos)..where((p) => p.orcamentoId.equals(orcamentoId))).go();
    await _db.batch((b) => b.insertAll(_db.pagamentos, [for (final p in parcelas) _companion(p, orcamentoId)]));
  });

  @override
  Future<void> salvar(Pagamento p) async {
    if (p.id == 0) {
      await _db.into(_db.pagamentos).insert(_companion(p, p.orcamentoId));
    } else {
      await (_db.update(_db.pagamentos)..where((t) => t.id.equals(p.id))).write(_companion(p, p.orcamentoId));
    }
  }

  PagamentosCompanion _companion(Pagamento p, int orcamentoId) => PagamentosCompanion(
    orcamentoId: Value(orcamentoId),
    numeroParcela: Value(p.numeroParcela),
    valor: Value(p.valor),
    vencimento: Value(p.vencimento),
    forma: Value(p.forma),
    recebidoEm: Value(p.recebidoEm),
  );

  @override
  Stream<List<Custo>> observarCustos() => (_db.select(_db.custos)..orderBy([(c) => OrderingTerm.desc(c.data)])).watch();

  @override
  Stream<List<Custo>> observarCustosDoOrcamento(int orcamentoId) =>
      (_db.select(_db.custos)..where((c) => c.orcamentoId.equals(orcamentoId))).watch();

  @override
  Future<void> salvarCusto(Custo c) async {
    final dados = CustosCompanion(
      orcamentoId: Value(c.orcamentoId),
      descricao: Value(c.descricao.trim()),
      tipo: Value(c.tipo),
      valor: Value(c.valor),
      data: Value(c.data),
    );
    if (c.id == 0) {
      await _db.into(_db.custos).insert(dados);
    } else {
      await (_db.update(_db.custos)..where((t) => t.id.equals(c.id))).write(dados);
    }
  }

  @override
  Future<void> excluirCusto(int id) => (_db.delete(_db.custos)..where((c) => c.id.equals(id))).go();
}
