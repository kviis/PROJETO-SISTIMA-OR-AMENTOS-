import 'pagamento.dart';

abstract interface class PagamentosRepository {
  Stream<List<Pagamento>> observarTodos();

  Stream<List<Pagamento>> observarDoOrcamento(int orcamentoId);

  /// Substitui as parcelas do orçamento pelas informadas.
  Future<void> definirParcelas(int orcamentoId, List<Pagamento> parcelas);

  Future<void> salvar(Pagamento pagamento);

  Stream<List<Custo>> observarCustos();

  Stream<List<Custo>> observarCustosDoOrcamento(int orcamentoId);

  Future<void> salvarCusto(Custo custo);

  Future<void> excluirCusto(int id);
}
