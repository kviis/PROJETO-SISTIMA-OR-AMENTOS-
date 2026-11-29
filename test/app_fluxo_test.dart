import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sistema_precificador/app.dart';
import 'package:sistema_precificador/core/di/providers.dart';
import 'package:sistema_precificador/features/orcamentos/data/orcamentos_repository_drift.dart';

import 'helpers.dart';

/// Fluxo principal pela interface: preço → cliente → orçamento → lista → painel.
void main() {
  setUpAll(prepararLocale);

  testWidgets('fluxo completo de orçamento', (tester) async {
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final db = criarBancoTeste();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db), relogioProvider.overrideWithValue(DateTime.now)],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Fechado em ${_mesAtual()}'), findsOneWidget);

    // 1. Ajustes › Tabela de preços: define o preço da massa corrida.
    await tester.tap(find.text('Ajustes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tabela de preços por m²'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Massa corrida'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Preço por m² (mão de obra)'), '15,50');
    await tester.tap(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('R\$ 15,50/m²'), findsOneWidget);

    // 2. Orçamentos › Novo, cadastrando o cliente no próprio formulário.
    await tester.tap(find.text('Orçamentos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Novo orçamento'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Novo cliente'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Nome ou empresa *'), 'Ana Lima');
    await tester.tap(find.widgetWithText(FilledButton, 'Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Ana Lima'), findsOneWidget);

    // 3. Serviço medido por paredes: 4 × 2,5 − 2 = 8 m² → R$ 124,00.
    await tester.tap(find.text('Adicionar serviço'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Massa corrida'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Por paredes'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Largura'), '4');
    await tester.enterText(find.widgetWithText(TextField, 'Altura'), '2,5');
    await tester.enterText(find.widgetWithText(TextField, 'Aberturas'), '2');
    await tester.pump();
    expect(find.text('Total: 8 m²'), findsOneWidget);
    await tester.tap(find.text('Usar metragem'));
    await tester.pumpAndSettle();
    expect(find.text('Subtotal: R\$ 124,00'), findsOneWidget);

    // 4. Salvar e conferir a lista e o banco.
    await tester.tap(find.widgetWithText(TextButton, 'Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Nº 0001 · Ana Lima'), findsOneWidget);
    expect(find.text('Orçamento enviado'), findsOneWidget);
    final salvo = await tester.runAsync(() => OrcamentosRepositoryDrift(db).buscar(1));
    expect(salvo!.itens.single.metragem, 8);

    // 5. O painel conta o novo acordo do mês.
    await tester.tap(find.text('Início'));
    await tester.pumpAndSettle();
    expect(find.text('Acordos'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await db.close();
  }, timeout: const Timeout(Duration(seconds: 90)));
}

String _mesAtual() {
  const meses = [
    'janeiro',
    'fevereiro',
    'março',
    'abril',
    'maio',
    'junho',
    'julho',
    'agosto',
    'setembro',
    'outubro',
    'novembro',
    'dezembro',
  ];
  final agora = DateTime.now();
  return '${meses[agora.month - 1]} de ${agora.year}';
}
