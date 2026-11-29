import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/orcamento.dart';
import '../domain/orcamentos_repository.dart';

class OrcamentosRepositoryDrift implements OrcamentosRepository {
  OrcamentosRepositoryDrift(this._db);

  final AppDatabase _db;

  @override
  Stream<List<OrcamentoDetalhado>> observarTodos() {
    final q = _db.select(_db.orcamentos).join([
      innerJoin(_db.clientes, _db.clientes.id.equalsExp(_db.orcamentos.clienteId)),
    ])..orderBy([OrderingTerm.desc(_db.orcamentos.criadoEm), OrderingTerm.desc(_db.orcamentos.id)]);

    // Os itens são salvos na mesma transação do orçamento, então a lista
    // atualiza junto quando eles mudam.
    return q.watch().asyncMap((linhas) async {
      final itens = await _db.select(_db.itensOrcamento).get();
      return [
        for (final l in linhas)
          OrcamentoDetalhado(
            orcamento: l.readTable(_db.orcamentos),
            cliente: l.readTable(_db.clientes),
            itens: itens.where((i) => i.orcamentoId == l.readTable(_db.orcamentos).id).toList(),
          ),
      ];
    });
  }

  @override
  Future<OrcamentoDetalhado> buscar(int id) async {
    final o = await (_db.select(_db.orcamentos)..where((t) => t.id.equals(id))).getSingle();
    final c = await (_db.select(_db.clientes)..where((t) => t.id.equals(o.clienteId))).getSingle();
    final itens = await (_db.select(_db.itensOrcamento)..where((i) => i.orcamentoId.equals(id))).get();
    return OrcamentoDetalhado(orcamento: o, cliente: c, itens: itens);
  }

  @override
  Future<int> salvar(Orcamento o, List<ItemOrcamento> itens) {
    return _db.transaction(() async {
      final dados = OrcamentosCompanion(
        clienteId: Value(o.clienteId),
        local: Value(o.local.trim()),
        prazoConclusao: Value(o.prazoConclusao),
        prazoPagamento: Value(o.prazoPagamento.trim()),
        formaPagamento: Value(o.formaPagamento),
        parcelas: Value(o.formaPagamento == FormaPagamento.cartaoCredito ? o.parcelas : 1),
        desconto: Value(o.desconto),
        descontoPercentual: Value(o.descontoPercentual),
        status: Value(o.status),
        observacoes: Value(o.observacoes.trim()),
      );
      final int id;
      if (o.novo) {
        id = await _db.into(_db.orcamentos).insert(dados);
      } else {
        id = o.id;
        await (_db.update(_db.orcamentos)..where((t) => t.id.equals(id))).write(dados);
        await (_db.delete(_db.itensOrcamento)..where((i) => i.orcamentoId.equals(id))).go();
      }
      await _db.batch(
        (b) => b.insertAll(_db.itensOrcamento, [
          for (final i in itens)
            ItensOrcamentoCompanion.insert(
              orcamentoId: id,
              servicoId: Value(i.servicoId),
              nomeServico: i.nomeServico,
              metragem: i.metragem,
              precoM2: i.precoM2,
            ),
        ]),
      );
      return id;
    });
  }

  @override
  Future<void> alterarStatus(int id, StatusOrcamento status) =>
      (_db.update(_db.orcamentos)..where((o) => o.id.equals(id))).write(OrcamentosCompanion(status: Value(status)));

  @override
  Future<void> excluir(int id) => (_db.delete(_db.orcamentos)..where((o) => o.id.equals(id))).go();
}
