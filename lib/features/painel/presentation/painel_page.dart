import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/brand/marca.dart';
import '../../../core/router/rotas.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/utils/formatos.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/resumo_mensal.dart';
import '../painel_providers.dart';

/// Tela inicial: resumo do mês (RF06/RF07).
///
/// Fase 3: os gráficos (serviços por status e financeiro mensal) entram
/// abaixo dos indicadores, usando o mesmo [ResumoMensal].
class PainelPage extends ConsumerWidget {
  const PainelPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mes = ref.watch(mesSelecionadoProvider);
    final seletor = ref.read(mesSelecionadoProvider.notifier);

    return Scaffold(
      body: AsyncView(
        valor: ref.watch(resumoMensalProvider),
        dados: (r) => ListView(
          padding: EdgeInsets.zero,
          children: [
            _Cabecalho(resumo: r, mes: mes, anterior: seletor.anterior, proximo: seletor.proximo),
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 860),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Financeiro do mês', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      _GradeFinanceira(resumo: r),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () => context.push(Rotas.novoOrcamento),
                        icon: const Icon(Icons.add),
                        label: const Text('Novo orçamento'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Cabecalho extends StatelessWidget {
  const _Cabecalho({required this.resumo, required this.mes, required this.anterior, required this.proximo});

  final ResumoMensal resumo;
  final DateTime mes;
  final VoidCallback anterior;
  final VoidCallback proximo;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.preto,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 12, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const LogoMarca(altura: 18),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Mês anterior',
                    onPressed: anterior,
                    icon: const Icon(Icons.chevron_left, color: AppColors.branco),
                  ),
                  IconButton(
                    tooltip: 'Próximo mês',
                    onPressed: proximo,
                    icon: const Icon(Icons.chevron_right, color: AppColors.branco),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Fechado em ${Formatos.mesAno(mes)}',
                style: const TextStyle(color: AppColors.textoSecundarioEscuro, fontSize: 13),
              ),
              Text(
                Formatos.moeda(resumo.valorFechado),
                style: const TextStyle(fontFamily: AppFonts.marca, color: AppColors.amarelo, fontSize: 32),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _Indicador(valor: resumo.totalAcordos, rotulo: 'Acordos'),
                  const SizedBox(width: 8),
                  _Indicador(valor: resumo.acordosFechados, rotulo: 'Fechados'),
                  const SizedBox(width: 8),
                  _Indicador(valor: resumo.servicosConcluidos, rotulo: 'Concluídos'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Indicador extends StatelessWidget {
  const _Indicador({required this.valor, required this.rotulo});

  final int valor;
  final String rotulo;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: AppColors.grafiteClaro, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$valor',
              style: const TextStyle(color: AppColors.branco, fontSize: 18, fontWeight: FontWeight.w700),
            ),
            Text(rotulo, style: const TextStyle(color: AppColors.textoSecundarioEscuro, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _GradeFinanceira extends StatelessWidget {
  const _GradeFinanceira({required this.resumo});

  final ResumoMensal resumo;

  @override
  Widget build(BuildContext context) {
    final itens = [
      ('Recebido', resumo.recebido, Icons.check_circle_outline),
      ('A receber', resumo.aReceber, Icons.schedule),
      ('Custos', resumo.custos, Icons.receipt_long_outlined),
      ('Lucro', resumo.lucro, Icons.trending_up),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 2.2,
      children: [
        for (final (rotulo, valor, icone) in itens)
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(icone),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rotulo, style: const TextStyle(fontSize: 12, color: AppColors.textoSecundario)),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            Formatos.moeda(valor),
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
