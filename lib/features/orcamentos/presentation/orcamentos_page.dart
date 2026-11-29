import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/rotas.dart';
import '../../../core/utils/formatos.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/orcamento.dart';
import '../orcamentos_providers.dart';
import 'widgets/etiqueta_status.dart';

class OrcamentosPage extends ConsumerWidget {
  const OrcamentosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orçamentos')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'novo-orcamento',
        onPressed: () => context.push(Rotas.novoOrcamento),
        icon: const Icon(Icons.add),
        label: const Text('Novo orçamento'),
      ),
      body: AsyncView(
        valor: ref.watch(orcamentosProvider),
        dados: (lista) => lista.isEmpty
            ? const EstadoVazio(
                icone: Icons.request_quote_outlined,
                texto:
                    'Nenhum orçamento ainda.\n'
                    'Defina seus preços em Ajustes › Tabela de preços e toque em "Novo orçamento".',
              )
            : ListaCentral(children: [for (final oc in lista) _CartaoOrcamento(oc)]),
      ),
    );
  }
}

class _CartaoOrcamento extends ConsumerWidget {
  const _CartaoOrcamento(this.oc);

  final OrcamentoDetalhado oc;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = oc.orcamento;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(16, 6, 4, 6),
        title: Text('Nº ${Formatos.numeroDocumento(o.id)} · ${oc.cliente.nome}'),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              EtiquetaStatus(o.status),
              Text('${Formatos.data(o.criadoEm)} · ${Formatos.metros(oc.metragemTotal)}'),
            ],
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(Formatos.moeda(oc.totais.total), style: const TextStyle(fontWeight: FontWeight.w700)),
            PopupMenuButton<_Acao>(
              tooltip: 'Mais ações',
              onSelected: (a) => _executar(context, ref, a),
              itemBuilder: (_) => [for (final a in _Acao.values) PopupMenuItem(value: a, child: Text(a.rotulo))],
            ),
          ],
        ),
        onTap: () => context.push(Rotas.orcamento(o.id)),
      ),
    );
  }

  Future<void> _executar(BuildContext context, WidgetRef ref, _Acao acao) async {
    final repo = ref.read(orcamentosRepositoryProvider);
    final id = oc.orcamento.id;
    switch (acao) {
      case _Acao.pdf:
        await context.push(Rotas.pdf(id));
      case _Acao.pagamentos:
        await context.push(Rotas.pagamentos(id));
      case _Acao.status:
        final novo = await _escolherStatus(context, oc.orcamento.status);
        if (novo != null) await repo.alterarStatus(id, novo);
      case _Acao.excluir:
        if (await confirmar(context, 'Excluir orçamento?', 'Esta ação não pode ser desfeita.')) {
          await repo.excluir(id);
        }
    }
  }
}

enum _Acao {
  pdf('Gerar PDF'),
  pagamentos('Pagamentos'),
  status('Alterar status'),
  excluir('Excluir');

  const _Acao(this.rotulo);
  final String rotulo;
}

Future<StatusOrcamento?> _escolherStatus(BuildContext context, StatusOrcamento atual) {
  return showDialog<StatusOrcamento>(
    context: context,
    builder: (ctx) => SimpleDialog(
      title: const Text('Status do trabalho'),
      children: [
        for (final s in StatusOrcamento.values)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, s),
            child: Row(
              children: [
                Icon(s == atual ? Icons.radio_button_checked : Icons.radio_button_off),
                const SizedBox(width: 12),
                Text(s.rotulo),
              ],
            ),
          ),
      ],
    ),
  );
}
