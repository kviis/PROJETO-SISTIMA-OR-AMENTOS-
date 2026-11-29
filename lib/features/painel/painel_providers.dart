import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import '../orcamentos/orcamentos_providers.dart';
import '../pagamentos/pagamentos_providers.dart';
import 'domain/resumo_mensal.dart';

/// Mês exibido no painel (padrão: mês atual).
class MesSelecionado extends Notifier<DateTime> {
  @override
  DateTime build() {
    final agora = ref.watch(relogioProvider)();
    return DateTime(agora.year, agora.month);
  }

  void anterior() => state = DateTime(state.year, state.month - 1);
  void proximo() => state = DateTime(state.year, state.month + 1);
}

final mesSelecionadoProvider = NotifierProvider<MesSelecionado, DateTime>(MesSelecionado.new);

/// Indicadores do mês selecionado, recalculados quando os dados mudam.
final resumoMensalProvider = Provider<AsyncValue<ResumoMensal>>((ref) {
  final orcamentos = ref.watch(orcamentosProvider);
  final pagamentos = ref.watch(pagamentosProvider);
  final custos = ref.watch(custosProvider);
  final mes = ref.watch(mesSelecionadoProvider);

  if (orcamentos.hasError) return AsyncError(orcamentos.error!, orcamentos.stackTrace!);
  if (!orcamentos.hasValue || !pagamentos.hasValue || !custos.hasValue) return const AsyncLoading();

  return AsyncData(
    ResumoMensal.calcular(
      mes: mes,
      orcamentos: orcamentos.requireValue,
      pagamentos: pagamentos.requireValue,
      custos: custos.requireValue,
    ),
  );
});
