import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/validadores.dart';
import '../../../core/widgets/widgets.dart';
import '../clientes_providers.dart';
import '../domain/cliente.dart';

/// Abre o formulário de cliente. Retorna o id salvo, ou null se cancelado.
Future<int?> abrirFormCliente(BuildContext context, [Cliente? cliente]) => showDialog<int>(
  context: context,
  builder: (_) => ClienteFormDialog(cliente: cliente),
);

class ClienteFormDialog extends ConsumerStatefulWidget {
  const ClienteFormDialog({super.key, this.cliente});

  final Cliente? cliente;

  @override
  ConsumerState<ClienteFormDialog> createState() => _ClienteFormDialogState();
}

class _ClienteFormDialogState extends ConsumerState<ClienteFormDialog> {
  final _form = GlobalKey<FormState>();
  late final _nome = TextEditingController(text: widget.cliente?.nome);
  late final _telefone = TextEditingController(text: widget.cliente?.telefone);
  late final _endereco = TextEditingController(text: widget.cliente?.endereco);
  late final _obs = TextEditingController(text: widget.cliente?.observacoes);
  late var _tipo = widget.cliente?.tipo ?? TipoCliente.residencial;

  bool get _novo => widget.cliente == null;

  @override
  void dispose() {
    for (final c in [_nome, _telefone, _endereco, _obs]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _salvar() async {
    if (!_form.currentState!.validate()) return;
    final base = widget.cliente ?? Cliente(nome: _nome.text);
    final id = await ref
        .read(clientesRepositoryProvider)
        .salvar(
          base.copyWith(
            nome: _nome.text,
            tipo: _tipo,
            telefone: _telefone.text,
            endereco: _endereco.text,
            observacoes: _obs.text,
          ),
        );
    if (mounted) Navigator.pop(context, id);
  }

  Future<void> _excluir() async {
    if (!await confirmar(context, 'Excluir cliente?', 'Só é possível excluir clientes sem orçamentos.')) {
      return;
    }
    if (!mounted) return;
    final ok = await executarComAviso(context, () => ref.read(clientesRepositoryProvider).excluir(widget.cliente!.id));
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_novo ? 'Novo cliente' : 'Editar cliente'),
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
                  autofocus: _novo,
                  decoration: const InputDecoration(labelText: 'Nome ou empresa *'),
                  validator: (v) => Validadores.obrigatorio(v, 'Informe o nome'),
                ),
                const SizedBox(height: 12),
                SegmentedButton<TipoCliente>(
                  segments: [for (final t in TipoCliente.values) ButtonSegment(value: t, label: Text(t.rotulo))],
                  selected: {_tipo},
                  onSelectionChanged: (s) => setState(() => _tipo = s.first),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _telefone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Telefone'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _endereco,
                  decoration: const InputDecoration(labelText: 'Endereço'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _obs,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Observações'),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        if (!_novo) TextButton(onPressed: _excluir, child: const Text('Excluir')),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: _salvar, child: const Text('Salvar')),
      ],
    );
  }
}
