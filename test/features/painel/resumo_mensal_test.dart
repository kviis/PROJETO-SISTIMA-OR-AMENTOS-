import 'package:flutter_test/flutter_test.dart';
import 'package:sistema_precificador/features/clientes/domain/cliente.dart';
import 'package:sistema_precificador/features/orcamentos/domain/orcamento.dart';
import 'package:sistema_precificador/features/pagamentos/domain/pagamento.dart';
import 'package:sistema_precificador/features/painel/domain/resumo_mensal.dart';

OrcamentoDetalhado _orc(int id, DateTime data, StatusOrcamento status, double valor) => OrcamentoDetalhado(
  orcamento: Orcamento(id: id, clienteId: 1, criadoEm: data, status: status),
  cliente: Cliente(id: 1, nome: 'Ana'),
  itens: [ItemOrcamento(nomeServico: 'X', metragem: 1, precoM2: valor)],
);

void main() {
  final nov = DateTime(2026, 11, 10);
  final out = DateTime(2026, 10, 10);

  test('indicadores e financeiro consideram só o mês', () {
    final r = ResumoMensal.calcular(
      mes: DateTime(2026, 11),
      orcamentos: [
        _orc(1, nov, StatusOrcamento.enviado, 100),
        _orc(2, nov, StatusOrcamento.fechado, 500),
        _orc(3, nov, StatusOrcamento.concluido, 300),
        _orc(4, nov, StatusOrcamento.recusado, 900),
        _orc(5, out, StatusOrcamento.fechado, 999), // outro mês
      ],
      pagamentos: [
        Pagamento(orcamentoId: 2, valor: 250, vencimento: nov, recebidoEm: nov),
        Pagamento(orcamentoId: 2, valor: 250, vencimento: DateTime(2026, 11, 30)),
        Pagamento(orcamentoId: 5, valor: 999, vencimento: out, recebidoEm: out),
      ],
      custos: [Custo(orcamentoId: 2, descricao: 'Ajudante', valor: 80, data: nov)],
    );

    expect(r.totalAcordos, 4);
    expect(r.acordosFechados, 2);
    expect(r.servicosConcluidos, 1);
    expect(r.valorFechado, 800);
    expect(r.recebido, 250);
    expect(r.aReceber, 250);
    expect(r.custos, 80);
    expect(r.lucro, 170);
  });

  test('status da parcela', () {
    final hoje = DateTime(2026, 11, 28);
    expect(
      Pagamento(orcamentoId: 1, valor: 1, vencimento: DateTime(2026, 11, 27)).statusEm(hoje),
      StatusPagamento.atrasado,
    );
    expect(Pagamento(orcamentoId: 1, valor: 1, vencimento: hoje).statusEm(hoje), StatusPagamento.aReceber);
    expect(
      Pagamento(orcamentoId: 1, valor: 1, vencimento: DateTime(2026, 1, 1), recebidoEm: hoje).statusEm(hoje),
      StatusPagamento.recebido,
    );
  });
}
