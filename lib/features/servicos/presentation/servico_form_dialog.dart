import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatos.dart';
import '../../../core/utils/validadores.dart';
import '../domain/servico.dart';
import '../servicos_providers.dart';

Future<void> abrirFormServico(BuildContext context, [Servico? servico]) => showDialog<void>(
  context: context,
  builder: (_) => ServicoFormDialog(servico: servico),
);

class ServicoFormDialog extends ConsumerStatefulWidget {
  const ServicoFormDialog({super.key, this.servico});

  final Servico? servico;

  @override
  ConsumerState<ServicoFormDialog> createState() => _ServicoFormDialogState();
}

class _ServicoFormDialogState extends ConsumerState<ServicoFormDialog> {
  final _form = GlobalKey<FormState>();
  late final _nome = TextEditingController(text: widget.servico?.nome);
  late final _descricao = TextEditingController(text: widget.servico?.descricao);
  late final _preco = TextEditingController(
    text: (widget.servico?.temPreco ?? false) ? Numeros.paraCampo(widget.servico!.precoM2) : '',
  );
  late var _categoria = widget.servico?.categoria ?? CategoriaServico.pintura;
  late var _ativo = widget.servico?.ativo ?? true;

  @override
  void dispose() {
    _nome.dispose();
    _descricao.dispose();
    _preco.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (!_form.currentState!.validate()) return;
    final base = widget.servico ?? Servico(nome: _nome.text, categoria: _categoria);
    await ref
        .read(servicosRepositoryProvider)
        .salvar(
          base.copyWith(
            nome: _nome.text,
            descricao: _descricao.text,
            categoria: _categoria,
            precoM2: Numeros.ler(_preco.text),
            ativo: _ativo,
          ),
        );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.servico == null ? 'Novo serviço' : 'Editar serviço'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nome,
                  decoration: const InputDecoration(labelText: 'Nome do serviço *'),
                  validator: (v) => Validadores.obrigatorio(v, 'Informe o nome'),
                ),
                const SizedBox(height: 12),
                SegmentedButton<CategoriaServico>(
                  segments: const [
                    ButtonSegment(value: CategoriaServico.pintura, label: Text('Pintura')),
                    ButtonSegment(value: CategoriaServico.textura, label: Text('Textura')),
                  ],
                  selected: {_categoria},
                  onSelectionChanged: (v) => setState(() => _categoria = v.first),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _preco,
                  autofocus: widget.servico != null,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Preço por m² (mão de obra)',
                    prefixText: r'R$ ',
                    suffixText: '/m²',
                  ),
                  validator: Validadores.numeroPositivo,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descricao,
                  decoration: const InputDecoration(labelText: 'Descrição'),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Disponível para novos orçamentos'),
                  value: _ativo,
                  onChanged: (v) => setState(() => _ativo = v),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: _salvar, child: const Text('Salvar')),
      ],
    );
  }
}
