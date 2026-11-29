import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/widgets.dart';
import '../clientes_providers.dart';
import '../domain/cliente.dart';
import 'cliente_form_dialog.dart';

class ClientesPage extends ConsumerWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clientes')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'novo-cliente',
        onPressed: () => abrirFormCliente(context),
        icon: const Icon(Icons.person_add),
        label: const Text('Novo cliente'),
      ),
      body: AsyncView(
        valor: ref.watch(clientesProvider),
        dados: (lista) => lista.isEmpty
            ? const EstadoVazio(
                icone: Icons.people_outline,
                texto: 'Nenhum cliente cadastrado.\nToque em "Novo cliente" para começar.',
              )
            : ListaCentral(children: [for (final c in lista) _CartaoCliente(c)]),
      ),
    );
  }
}

class _CartaoCliente extends StatelessWidget {
  const _CartaoCliente(this.cliente);

  final Cliente cliente;

  @override
  Widget build(BuildContext context) {
    final c = cliente;
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(c.tipo == TipoCliente.empresarial ? Icons.business : Icons.home)),
        title: Text(c.nome),
        subtitle: Text(
          [c.tipo.rotulo, if (c.telefone.isNotEmpty) c.telefone, if (c.endereco.isNotEmpty) c.endereco].join(' · '),
        ),
        onTap: () => abrirFormCliente(context, c),
      ),
    );
  }
}
