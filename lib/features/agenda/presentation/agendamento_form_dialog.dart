import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/formatos.dart';
import '../../../core/utils/validadores.dart';
import '../../../core/widgets/widgets.dart';
import '../agenda_providers.dart';
import '../domain/agendamento.dart';

Future<void> abrirFormAgendamento(BuildContext context, [Agendamento? agendamento]) => showDialog<void>(
  context: context,
  builder: (_) => AgendamentoFormDialog(agendamento: agendamento),
);

class AgendamentoFormDialog extends ConsumerStatefulWidget {
  const AgendamentoFormDialog({super.key, this.agendamento});

  final Agendamento? agendamento;

  @override
  ConsumerState<AgendamentoFormDialog> createState() => _AgendamentoFormDialogState();
}

class _AgendamentoFormDialogState extends ConsumerState<AgendamentoFormDialog> {
  final _form = GlobalKey<FormState>();
  late final _nome = TextEditingController(text: widget.agendamento?.nome);
  late final _local = TextEditingController(text: widget.agendamento?.local);
  late final _telefone = TextEditingController(text: widget.agendamento?.telefone);
  late final _obs = TextEditingController(text: widget.agendamento?.observacoes);
  late var _tipo = widget.agendamento?.tipo ?? TipoCompromisso.visitaOrcamento;
  late var _dataHora = widget.agendamento?.dataHora ?? _proximaHoraCheia();

  static DateTime _proximaHoraCheia() {
    final a = DateTime.now().add(const Duration(hours: 1));
    return DateTime(a.year, a.month, a.day, a.hour);
  }

  @override
  void dispose() {
    for (final c in [_nome, _local, _telefone, _obs]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _escolherDataHora() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _dataHora,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 730)),
    );
    if (d == null || !mounted) return;
    final h = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_dataHora));
    if (h == null) return;
    setState(() => _dataHora = DateTime(d.year, d.month, d.day, h.hour, h.minute));
  }

  Future<void> _salvar() async {
    if (!_form.currentState!.validate()) return;
    final a = widget.agendamento;
    await ref
        .read(agendaRepositoryProvider)
        .salvar(
          Agendamento(
            id: a?.id ?? 0,
            clienteId: a?.clienteId,
            nome: _nome.text,
            local: _local.text,
            telefone: _telefone.text,
            dataHora: _dataHora,
            tipo: _tipo,
            observacoes: _obs.text,
            concluido: a?.concluido ?? false,
          ),
        );
    if (mounted) Navigator.pop(context);
  }

  Future<void> _excluir() async {
    if (!await confirmar(context, 'Excluir compromisso?', 'Esta ação não pode ser desfeita.')) return;
    await ref.read(agendaRepositoryProvider).excluir(widget.agendamento!.id);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.agendamento == null ? 'Novo compromisso' : 'Editar compromisso'),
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
                  decoration: const InputDecoration(labelText: 'Nome *'),
                  validator: (v) => Validadores.obrigatorio(v, 'Informe o nome'),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: _escolherDataHora,
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: 'Data e hora', suffixIcon: Icon(Icons.event)),
                    child: Text(Formatos.dataHora(_dataHora)),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<TipoCompromisso>(
                  initialValue: _tipo,
                  decoration: const InputDecoration(labelText: 'Tipo'),
                  items: [for (final t in TipoCompromisso.values) DropdownMenuItem(value: t, child: Text(t.rotulo))],
                  onChanged: (t) => setState(() => _tipo = t!),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _local,
                  decoration: const InputDecoration(labelText: 'Local'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _telefone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Telefone para contato'),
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
        if (widget.agendamento != null) TextButton(onPressed: _excluir, child: const Text('Excluir')),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: _salvar, child: const Text('Salvar')),
      ],
    );
  }
}
