import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../brand/marca.dart';
import '../config/app_config.dart';

/// Itens do menu principal, na mesma ordem dos ramos do router.
const _destinos = [
  (Icons.space_dashboard_outlined, Icons.space_dashboard, 'Início'),
  (Icons.request_quote_outlined, Icons.request_quote, 'Orçamentos'),
  (Icons.event_outlined, Icons.event, 'Agenda'),
  (Icons.people_outline, Icons.people, 'Clientes'),
  (Icons.tune_outlined, Icons.tune, 'Ajustes'),
];

/// Menu inferior no celular e menu lateral no desktop.
class ShellAdaptativo extends StatelessWidget {
  const ShellAdaptativo({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _ir(int i) => shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final desktop = MediaQuery.sizeOf(context).width >= AppConfig.larguraDesktop;

    if (desktop) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _ir,
              labelType: NavigationRailLabelType.all,
              leading: const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: SimboloMarca(largura: 44)),
              destinations: [
                for (final (icone, selecionado, rotulo) in _destinos)
                  NavigationRailDestination(icon: Icon(icone), selectedIcon: Icon(selecionado), label: Text(rotulo)),
              ],
            ),
            Expanded(child: shell),
          ],
        ),
      );
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _ir,
        destinations: [
          for (final (icone, selecionado, rotulo) in _destinos)
            NavigationDestination(icon: Icon(icone), selectedIcon: Icon(selecionado), label: rotulo),
        ],
      ),
    );
  }
}
