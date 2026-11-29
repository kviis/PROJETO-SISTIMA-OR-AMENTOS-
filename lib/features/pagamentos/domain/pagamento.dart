import '../../orcamentos/domain/orcamento.dart';

enum StatusPagamento {
  aReceber('A receber'),
  recebido('Recebido'),
  atrasado('Atrasado');

  const StatusPagamento(this.rotulo);
  final String rotulo;
}

/// Parcela a receber de um acordo (RF05).
class Pagamento {
  const Pagamento({
    this.id = 0,
    required this.orcamentoId,
    this.numeroParcela = 1,
    required this.valor,
    required this.vencimento,
    this.forma = FormaPagamento.pix,
    this.recebidoEm,
  });

  final int id;
  final int orcamentoId;
  final int numeroParcela;
  final double valor;
  final DateTime vencimento;
  final FormaPagamento forma;

  /// Data em que foi recebido; null = ainda não recebido.
  final DateTime? recebidoEm;

  bool get recebido => recebidoEm != null;

  StatusPagamento statusEm(DateTime hoje) {
    if (recebido) return StatusPagamento.recebido;
    final dia = DateTime(hoje.year, hoje.month, hoje.day);
    return vencimento.isBefore(dia) ? StatusPagamento.atrasado : StatusPagamento.aReceber;
  }

  Pagamento marcarRecebido(DateTime? quando) => Pagamento(
    id: id,
    orcamentoId: orcamentoId,
    numeroParcela: numeroParcela,
    valor: valor,
    vencimento: vencimento,
    forma: forma,
    recebidoEm: quando,
  );
}

enum TipoCusto {
  maoDeObra('Mão de obra / ajudantes'),
  deslocamento('Deslocamento'),
  ferramentas('Ferramentas'),
  outros('Outros');

  const TipoCusto(this.rotulo);
  final String rotulo;
}

/// Custo do serviço, usado no cálculo do lucro (o material é do cliente).
class Custo {
  const Custo({
    this.id = 0,
    required this.orcamentoId,
    required this.descricao,
    this.tipo = TipoCusto.outros,
    required this.valor,
    required this.data,
  });

  final int id;
  final int orcamentoId;
  final String descricao;
  final TipoCusto tipo;
  final double valor;
  final DateTime data;
}
