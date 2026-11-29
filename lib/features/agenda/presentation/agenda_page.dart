import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatos.dart';
import '../../../core/widgets/widgets.dart';
import '../agenda_providers.dart';
import '../domain/agendamento.dart';
import 'agendamento_form_dialog.dart';

/// Próximos compromissos (RF08, Fase 4).
///
/// Base pronta: lista por dia, cadastro e conclusão.
/// Próximos passos da Fase 4: visão de calendário, lembretes e atalho
/// para ligar/WhatsApp.
class AgendaPage extends ConsumerWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agenda')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'novo-compromisso',
        onPressed: () => abrirFormAgendamento(context),
        icon: const Icon(Icons.add),
        label: const Text('Agendar'),
      ),
      body: AsyncView(
        valor: ref.watch(proximosCompromissosProvider),
        dados: (lista) {
          if (lista.isEmpty) {
            return const EstadoVazio(icone: Icons.event_outlined, texto: 'Nenhum compromisso agendado.');
          }
          final porDia = <DateTime, List<Agendamento>>{};
          for (final a in lista) {
            final dia = DateTime(a.dataHora.year, a.dataHora.month, a.dataHora.day);
            porDia.putIfAbsent(dia, () => []).add(a);
          }
          return ListaCentral(
            children: [
              for (final MapEntry(key: dia, value: itens) in porDia.entries) ...[
                TituloSecao(Formatos.data(dia)),
                for (final a in itens) _CartaoCompromisso(a),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _CartaoCompromisso extends ConsumerWidget {
  const _CartaoCompromisso(this.a);

  final Agendamento a;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        leading: Text(Formatos.hora(a.dataHora), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        title: Text(a.nome, style: TextStyle(decoration: a.concluido ? TextDecoration.lineThrough : null)),
        subtitle: Text(
          [a.tipo.rotulo, if (a.local.isNotEmpty) a.local, if (a.telefone.isNotEmpty) a.telefone].join(' · '),
        ),
        trailing: IconButton(
          tooltip: a.concluido ? 'Reabrir' : 'Marcar como feito',
          icon: Icon(
            a.concluido ? Icons.check_circle : Icons.radio_button_unchecked,
            color: a.concluido ? AppColors.preto : AppColors.textoSecundario,
          ),
          onPressed: () => ref.read(agendaRepositoryProvider).salvar(a.copyWith(concluido: !a.concluido)),
        ),
        onTap: () => abrirFormAgendamento(context, a),
      ),
    );
  }
}
