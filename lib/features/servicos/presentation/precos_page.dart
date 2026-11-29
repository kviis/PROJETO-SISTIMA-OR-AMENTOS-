import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatos.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/servico.dart';
import '../servicos_providers.dart';
import 'servico_form_dialog.dart';

/// Tabela de preços por m², editada pelo prestador.
class PrecosPage extends ConsumerWidget {
  const PrecosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tabela de preços por m²')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'novo-servico',
        onPressed: () => abrirFormServico(context),
        icon: const Icon(Icons.add),
        label: const Text('Novo serviço'),
      ),
      body: AsyncView(
        valor: ref.watch(servicosProvider),
        dados: (lista) => ListaCentral(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(4, 0, 4, 8),
              child: Text(
                'O valor do orçamento é metragem × preço por m². '
                'O material é fornecido pelo cliente: informe só o valor da mão de obra.',
              ),
            ),
            for (final cat in CategoriaServico.values) ...[
              TituloSecao(cat.rotulo),
              for (final s in lista.where((s) => s.categoria == cat)) _CartaoServico(s),
            ],
          ],
        ),
      ),
    );
  }
}

class _CartaoServico extends StatelessWidget {
  const _CartaoServico(this.servico);

  final Servico servico;

  @override
  Widget build(BuildContext context) {
    final s = servico;
    return Card(
      child: ListTile(
        title: Text(s.nome, style: TextStyle(decoration: s.ativo ? null : TextDecoration.lineThrough)),
        subtitle: Text(s.ativo ? s.descricao : 'Inativo · ${s.descricao}'),
        trailing: Text(
          s.temPreco ? '${Formatos.moeda(s.precoM2)}/m²' : 'Definir preço',
          style: TextStyle(fontWeight: FontWeight.w700, color: s.temPreco ? null : AppColors.erro),
        ),
        onTap: () => abrirFormServico(context, s),
      ),
    );
  }
}
