import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sistema_precificador/core/database/app_database.dart';
import 'package:sistema_precificador/core/errors/app_exception.dart';
import 'package:sistema_precificador/features/agenda/data/agenda_repository_drift.dart';
import 'package:sistema_precificador/features/agenda/domain/agendamento.dart';
import 'package:sistema_precificador/features/clientes/data/clientes_repository_drift.dart';
import 'package:sistema_precificador/features/clientes/domain/cliente.dart';
import 'package:sistema_precificador/features/configuracoes/data/prestador_repository_drift.dart';
import 'package:sistema_precificador/features/configuracoes/domain/prestador.dart';
import 'package:sistema_precificador/features/orcamentos/data/orcamentos_repository_drift.dart';
import 'package:sistema_precificador/features/orcamentos/domain/calculo.dart';
import 'package:sistema_precificador/features/orcamentos/domain/orcamento.dart';
import 'package:sistema_precificador/features/orcamentos/pdf/nota_pdf.dart';
import 'package:sistema_precificador/features/pagamentos/data/pagamentos_repository_drift.dart';
import 'package:sistema_precificador/features/pagamentos/domain/pagamento.dart';
import 'package:sistema_precificador/features/servicos/data/servicos_repository_drift.dart';

import '../helpers.dart';

void main() {
  late AppDatabase db;

  setUpAll(prepararLocale);
  setUp(() => db = criarBancoTeste());
  tearDown(() => db.close());

  test('banco novo vem com o catálogo do escopo, preços zerados', () async {
    final servicos = await ServicosRepositoryDrift(db).observarTodos().first;
    expect(servicos, hasLength(8));
    expect(servicos.first.nome, 'Massa corrida');
    expect(servicos.every((s) => s.precoM2 == 0), isTrue);
  });

  test('orçamento: salvar, editar (substitui itens), status e exclusão', () async {
    final clientes = ClientesRepositoryDrift(db);
    final orcamentos = OrcamentosRepositoryDrift(db);
    final cliente = await clientes.salvar(Cliente(nome: 'Maria Souza'));

    final id = await orcamentos.salvar(Orcamento(clienteId: cliente), const [
      ItemOrcamento(nomeServico: 'Massa corrida', metragem: 20, precoM2: 15),
      ItemOrcamento(nomeServico: 'Efeito rocha', metragem: 8, precoM2: 60),
    ]);
    expect((await orcamentos.buscar(id)).totais.total, 780);

    await orcamentos.salvar(Orcamento(id: id, clienteId: cliente, local: 'Sala'), const [
      ItemOrcamento(nomeServico: 'Massa corrida', metragem: 25, precoM2: 15),
    ]);
    final editado = await orcamentos.buscar(id);
    expect(editado.orcamento.local, 'Sala');
    expect(editado.itens.single.metragem, 25);

    await orcamentos.alterarStatus(id, StatusOrcamento.fechado);
    expect((await orcamentos.observarTodos().first).single.orcamento.status, StatusOrcamento.fechado);

    // Cliente com orçamento não pode ser excluído.
    await expectLater(clientes.excluir(cliente), throwsA(isA<AppException>()));
    await orcamentos.excluir(id);
    await clientes.excluir(cliente);
    expect(await clientes.observarTodos().first, isEmpty);
  });

  test('pagamentos: parcelas substituídas e marcadas como recebidas', () async {
    final cliente = await ClientesRepositoryDrift(db).salvar(Cliente(nome: 'Ana'));
    final orc = await OrcamentosRepositoryDrift(db)
        .salvar(Orcamento(clienteId: cliente), const [ItemOrcamento(nomeServico: 'X', metragem: 10, precoM2: 10)]);
    final repo = PagamentosRepositoryDrift(db);
    Future<void> definir(int n) => repo.definirParcelas(orc, [
      for (final (i, v) in Calculo.parcelas(100, n).indexed)
        Pagamento(orcamentoId: orc, numeroParcela: i + 1, valor: v, vencimento: DateTime(2026, 12 + i)),
    ]);

    await definir(3);
    await definir(2);
    final lista = await repo.observarDoOrcamento(orc).first;
    expect(lista.map((p) => p.valor), [50, 50]);

    await repo.salvar(lista.first.marcarRecebido(DateTime(2026, 12, 5)));
    expect((await repo.observarTodos().first).first.recebido, isTrue);
  });

  test('agenda lista só compromissos a partir da data', () async {
    final repo = AgendaRepositoryDrift(db);
    await repo.salvar(Agendamento(nome: 'Passado', dataHora: DateTime(2026, 1, 1)));
    await repo.salvar(Agendamento(nome: 'Visita', dataHora: DateTime(2026, 12, 2, 9)));
    final lista = await repo.observarAPartirDe(DateTime(2026, 11, 28)).first;
    expect(lista.map((a) => a.nome), ['Visita']);
  });

  test('gera o PDF da nota com a marca e fontes embutidas', () async {
    await PrestadorRepositoryDrift(db).salvar(
      const Prestador(nomePrestador: 'Silva Pinturas', documento: '12.345.678/0001-90', telefone: '(11) 98888-7777'),
    );
    final cliente = await ClientesRepositoryDrift(db).salvar(
      Cliente(nome: 'Condomínio Solar', tipo: TipoCliente.empresarial, endereco: 'Rua das Flores, 100 — Bloco B'),
    );
    final orcamentos = OrcamentosRepositoryDrift(db);
    final id = await orcamentos.salvar(
      Orcamento(
        clienteId: cliente,
        prazoConclusao: DateTime(2026, 12, 20),
        prazoPagamento: '50% na entrada e 50% na conclusão',
        formaPagamento: FormaPagamento.cartaoCredito,
        parcelas: 3,
        desconto: 5,
        descontoPercentual: true,
      ),
      const [
        ItemOrcamento(nomeServico: 'Serviço completo', metragem: 85.5, precoM2: 28),
        ItemOrcamento(nomeServico: 'Cimento queimado', metragem: 14, precoM2: 55),
      ],
    );

    final bytes = await gerarNotaPdf(
      await orcamentos.buscar(id),
      await PrestadorRepositoryDrift(db).carregar(),
      fontes: fontesPdfTeste(),
      geradoEm: DateTime(2026, 11, 28, 14, 30),
    );
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');

    final saida = Platform.environment['PDF_SAIDA'];
    if (saida != null) File(saida).writeAsBytesSync(bytes);
  });
}
