import '../../../core/utils/formatos.dart';
import '../../orcamentos/domain/orcamento.dart';
import '../../pagamentos/domain/pagamento.dart';

/// Indicadores do mês para o painel (RF06 e RF07).
class ResumoMensal {
  const ResumoMensal({
    required this.mes,
    required this.totalAcordos,
    required this.acordosFechados,
    required this.servicosConcluidos,
    required this.valorFechado,
    required this.recebido,
    required this.aReceber,
    required this.custos,
  });

  final DateTime mes;

  /// Orçamentos enviados no mês.
  final int totalAcordos;

  /// Orçamentos do mês aceitos pelo cliente (fechado, em andamento ou concluído).
  final int acordosFechados;

  /// Orçamentos do mês com o serviço concluído.
  final int servicosConcluidos;

  /// Soma dos totais dos acordos fechados no mês.
  final double valorFechado;

  /// Pagamentos recebidos no mês.
  final double recebido;

  /// Parcelas com vencimento no mês ainda não recebidas.
  final double aReceber;

  /// Custos registrados no mês.
  final double custos;

  double get lucro => Numeros.centavos(recebido - custos);

  /// Calcula o resumo de [mes] (só ano e mês importam).
  factory ResumoMensal.calcular({
    required DateTime mes,
    required List<OrcamentoDetalhado> orcamentos,
    required List<Pagamento> pagamentos,
    required List<Custo> custos,
  }) {
    bool noMes(DateTime d) => d.year == mes.year && d.month == mes.month;

    final doMes = orcamentos.where((o) => noMes(o.orcamento.criadoEm)).toList();
    final fechados = doMes.where((o) => o.orcamento.status.fechadoOuAlem).toList();

    double soma(Iterable<double> v) => Numeros.centavos(v.fold(0.0, (a, b) => a + b));

    return ResumoMensal(
      mes: DateTime(mes.year, mes.month),
      totalAcordos: doMes.length,
      acordosFechados: fechados.length,
      servicosConcluidos: doMes.where((o) => o.orcamento.status == StatusOrcamento.concluido).length,
      valorFechado: soma(fechados.map((o) => o.totais.total)),
      recebido: soma(pagamentos.where((p) => p.recebido && noMes(p.recebidoEm!)).map((p) => p.valor)),
      aReceber: soma(pagamentos.where((p) => !p.recebido && noMes(p.vencimento)).map((p) => p.valor)),
      custos: soma(custos.where((c) => noMes(c.data)).map((c) => c.valor)),
    );
  }
}
