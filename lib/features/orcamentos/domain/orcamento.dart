import '../../clientes/domain/cliente.dart';
import 'calculo.dart';

/// Ciclo do trabalho (RF04): enviado → fechado → em andamento → concluído, ou recusado.
enum StatusOrcamento {
  enviado('Orçamento enviado'),
  fechado('Fechado'),
  emAndamento('Em andamento'),
  concluido('Concluído'),
  recusado('Recusado');

  const StatusOrcamento(this.rotulo);
  final String rotulo;

  /// Conta como "acordo fechado" nos indicadores.
  bool get fechadoOuAlem => this == fechado || this == emAndamento || this == concluido;
}

/// Formas de pagamento aceitas (RF05).
enum FormaPagamento {
  pix('Pix'),
  dinheiro('Dinheiro'),
  cartaoCredito('Cartão de crédito');

  const FormaPagamento(this.rotulo);
  final String rotulo;
}

/// Cabeçalho do orçamento/acordo.
class Orcamento {
  Orcamento({
    this.id = 0,
    required this.clienteId,
    this.local = '',
    DateTime? criadoEm,
    this.prazoConclusao,
    this.prazoPagamento = '',
    this.formaPagamento = FormaPagamento.pix,
    this.parcelas = 1,
    this.desconto = 0,
    this.descontoPercentual = false,
    this.status = StatusOrcamento.enviado,
    this.observacoes = '',
  }) : criadoEm = criadoEm ?? DateTime.now();

  final int id;
  final int clienteId;
  final String local;
  final DateTime criadoEm;
  final DateTime? prazoConclusao;
  final String prazoPagamento;
  final FormaPagamento formaPagamento;
  final int parcelas;

  /// Em reais, ou % quando [descontoPercentual] = true.
  final double desconto;
  final bool descontoPercentual;
  final StatusOrcamento status;
  final String observacoes;

  bool get novo => id == 0;
}

/// Linha de serviço do orçamento.
///
/// Nome e preço são copiados do catálogo no momento do orçamento, para que
/// mudanças futuras na tabela de preços não alterem orçamentos já enviados.
class ItemOrcamento {
  const ItemOrcamento({
    this.id = 0,
    this.orcamentoId = 0,
    this.servicoId,
    required this.nomeServico,
    required this.metragem,
    required this.precoM2,
  });

  final int id;
  final int orcamentoId;
  final int? servicoId;
  final String nomeServico;
  final double metragem;
  final double precoM2;

  double get subtotal => Calculo.subtotalItem(metragem, precoM2);
}

/// Orçamento com cliente e itens: o que as telas e o PDF usam.
class OrcamentoDetalhado {
  const OrcamentoDetalhado({required this.orcamento, required this.cliente, required this.itens});

  final Orcamento orcamento;
  final Cliente cliente;
  final List<ItemOrcamento> itens;

  ResumoValores get totais => Calculo.totais(
    itens.map((i) => (metragem: i.metragem, precoM2: i.precoM2)),
    desconto: orcamento.desconto,
    percentual: orcamento.descontoPercentual,
  );

  double get metragemTotal => itens.fold(0.0, (s, i) => s + i.metragem);

  /// Local do serviço; se vazio, o endereço do cliente.
  String get localServico => orcamento.local.isNotEmpty ? orcamento.local : cliente.endereco;
}
