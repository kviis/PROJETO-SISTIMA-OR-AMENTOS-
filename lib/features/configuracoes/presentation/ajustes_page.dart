import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/providers.dart';
import '../../../core/router/rotas.dart';
import '../../../core/utils/formatos.dart';
import '../../../core/widgets/widgets.dart';

/// Menu de ajustes: tabela de preços, dados do prestador e sincronização.
class AjustesPage extends ConsumerWidget {
  const AjustesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ultima = ref.watch(syncServiceProvider).ultimaSincronizacao;
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListaCentral(
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.price_change_outlined),
              title: const Text('Tabela de preços por m²'),
              subtitle: const Text('Pinturas e texturas cobradas por metro quadrado'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go(Rotas.precos),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.badge_outlined),
              title: const Text('Dados do prestador'),
              subtitle: const Text('Nome, contato, logo e assinatura do PDF'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go(Rotas.prestador),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.cloud_sync_outlined),
              title: const Text('Sincronização'),
              subtitle: Text(
                ultima == null
                    ? 'Em breve: celular e computador com os mesmos dados'
                    : 'Última: ${Formatos.dataHora(ultima)}',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
