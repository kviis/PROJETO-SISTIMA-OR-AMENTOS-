import 'orcamento.dart';

abstract interface class OrcamentosRepository {
  /// Todos os orçamentos, mais recentes primeiro.
  Stream<List<OrcamentoDetalhado>> observarTodos();

  Future<OrcamentoDetalhado> buscar(int id);

  /// Salva o orçamento e substitui todos os seus itens. Retorna o id.
  Future<int> salvar(Orcamento orcamento, List<ItemOrcamento> itens);

  Future<void> alterarStatus(int id, StatusOrcamento status);

  Future<void> excluir(int id);
}
