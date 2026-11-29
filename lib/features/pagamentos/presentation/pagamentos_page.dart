import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatos.dart';
import '../../../core/widgets/widgets.dart';
import '../../orcamentos/domain/calculo.dart';
import '../../orcamentos/domain/orcamento.dart';
import '../../orcamentos/orcamentos_providers.dart';
import '../domain/pagamento.dart';
import '../pagamentos_providers.dart';

/// Parcelas de um acordo (RF05, Fase 2).
///
/// Base pronta: gerar parcelas a partir do orçamento e marcar como recebidas.
/// Próximos passos da Fase 2: editar vencimentos e registrar custos.
class PagamentosPage extends ConsumerWidget {
  const PagamentosPage({super.key, required this.orcamentoId});

  final int orcamentoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orcamento = ref.watch(orcamentoProvider(orcamentoId));
    final parcelas = ref.watch(pagamentosDoOrcamentoProvider(orcamentoId));

    return Scaffold(
      appBar: AppBar(title: Text('Pagamentos · Nº ${Formatos.numeroDocumento(orcamentoId)}')),
      body: AsyncView(
        valor: orcamento,
        dados: (oc) => AsyncView(
          valor: parcelas,
          dados: (lista) => ListaCentral(
            children: [
              _Resumo(oc: oc, parcelas: lista),
              const TituloSecao('Parcelas'),
              if (lista.isEmpty)
                const Padding(padding: EdgeInsets.all(8), child: Text('Nenhuma parcela registrada para este acordo.')),
              for (final p in lista) _LinhaParcela(p),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _gerarParcelas(context, ref, oc, lista.isNotEmpty),
                icon: const Icon(Icons.auto_awesome_outlined),
                label: Text(lista.isEmpty ? 'Gerar parcelas do orçamento' : 'Refazer parcelas'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Uma parcela por mês a partir de hoje, conforme a forma e o número de
  /// parcelas do orçamento.
  Future<void> _gerarParcelas(BuildContext context, WidgetRef ref, OrcamentoDetalhado oc, bool existe) async {
    if (existe && !await confirmar(context, 'Refazer parcelas?', 'As parcelas atuais serão substituídas.')) {
      return;
    }
    final o = oc.orcamento;
    final hoje = DateTime.now();
    final valores = Calculo.parcelas(oc.totais.total, o.parcelas);
    await ref.read(pagamentosRepositoryProvider).definirParcelas(o.id, [
      for (final (i, v) in valores.indexed)
        Pagamento(
          orcamentoId: o.id,
          numeroParcela: i + 1,
          valor: v,
          vencimento: DateTime(hoje.year, hoje.month + i, hoje.day),
          forma: o.formaPagamento,
        ),
    ]);
  }
}

class _Resumo extends StatelessWidget {
  const _Resumo({required this.oc, required this.parcelas});

  final OrcamentoDetalhado oc;
  final List<Pagamento> parcelas;

  @override
  Widget build(BuildContext context) {
    final recebido = parcelas.where((p) => p.recebido).fold(0.0, (s, p) => s + p.valor);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(oc.cliente.nome, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('Total do acordo: ${Formatos.moeda(oc.totais.total)}'),
            Text('Recebido: ${Formatos.moeda(recebido)}'),
            Text('Falta receber: ${Formatos.moeda(Numeros.centavos(oc.totais.total - recebido))}'),
          ],
        ),
      ),
    );
  }
}

class _LinhaParcela extends ConsumerWidget {
  const _LinhaParcela(this.p);

  final Pagamento p;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = p.statusEm(DateTime.now());
    return Card(
      child: CheckboxListTile(
        value: p.recebido,
        onChanged: (v) => ref.read(pagamentosRepositoryProvider).salvar(p.marcarRecebido(v! ? DateTime.now() : null)),
        title: Text('Parcela ${p.numeroParcela} · ${Formatos.moeda(p.valor)}'),
        subtitle: Text(
          '${p.forma.rotulo} · vence ${Formatos.data(p.vencimento)}'
          '${p.recebido ? ' · recebido em ${Formatos.data(p.recebidoEm!)}' : ''}',
        ),
        secondary: Etiqueta(
          status.rotulo,
          fundo: switch (status) {
            StatusPagamento.recebido => AppColors.preto,
            StatusPagamento.aReceber => AppColors.amareloClaro,
            StatusPagamento.atrasado => AppColors.erro,
          },
          cor: status == StatusPagamento.aReceber ? AppColors.preto : AppColors.branco,
        ),
      ),
    );
  }
}
