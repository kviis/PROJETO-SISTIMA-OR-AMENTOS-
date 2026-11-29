import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/agenda/presentation/agenda_page.dart';
import '../../features/clientes/presentation/clientes_page.dart';
import '../../features/configuracoes/presentation/ajustes_page.dart';
import '../../features/configuracoes/presentation/prestador_page.dart';
import '../../features/orcamentos/presentation/nota_pdf_page.dart';
import '../../features/orcamentos/presentation/orcamento_form_page.dart';
import '../../features/orcamentos/presentation/orcamentos_page.dart';
import '../../features/pagamentos/presentation/pagamentos_page.dart';
import '../../features/painel/presentation/painel_page.dart';
import '../../features/servicos/presentation/precos_page.dart';
import '../widgets/shell_adaptativo.dart';
import 'rotas.dart';

final _raiz = GlobalKey<NavigatorState>(debugLabel: 'raiz');

/// Telas abertas por cima do menu (formulários e detalhes) usam [_raiz].
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _raiz,
    initialLocation: Rotas.inicio,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => ShellAdaptativo(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: Rotas.inicio, builder: (_, _) => const PainelPage())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Rotas.orcamentos,
                builder: (_, _) => const OrcamentosPage(),
                routes: [
                  GoRoute(path: 'novo', parentNavigatorKey: _raiz, builder: (_, _) => const OrcamentoFormPage()),
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: _raiz,
                    builder: (_, s) => OrcamentoFormPage(orcamentoId: _id(s)),
                    routes: [
                      GoRoute(
                        path: 'pdf',
                        parentNavigatorKey: _raiz,
                        builder: (_, s) => NotaPdfPage(orcamentoId: _id(s)),
                      ),
                      GoRoute(
                        path: 'pagamentos',
                        parentNavigatorKey: _raiz,
                        builder: (_, s) => PagamentosPage(orcamentoId: _id(s)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Rotas.agenda, builder: (_, _) => const AgendaPage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Rotas.clientes, builder: (_, _) => const ClientesPage())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Rotas.ajustes,
                builder: (_, _) => const AjustesPage(),
                routes: [
                  GoRoute(path: 'precos', builder: (_, _) => const PrecosPage()),
                  GoRoute(path: 'prestador', builder: (_, _) => const PrestadorPage()),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

int _id(GoRouterState s) => int.parse(s.pathParameters['id']!);
