import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/formatos.dart';
import '../../domain/calculo.dart';

/// Calcula a metragem a partir de paredes (largura × altura − portas/janelas).
/// Retorna a área em m², ou null se cancelado.
Future<double?> medirPorParedes(BuildContext context) =>
    showDialog<double>(context: context, builder: (_) => const ParedesDialog());

class ParedesDialog extends StatefulWidget {
  const ParedesDialog({super.key});

  @override
  State<ParedesDialog> createState() => _ParedesDialogState();
}

class _ParedesDialogState extends State<ParedesDialog> {
  final List<List<TextEditingController>> _linhas = [];

  @override
  void initState() {
    super.initState();
    _novaLinha();
  }

  void _novaLinha() => _linhas.add(List.generate(3, (_) => TextEditingController()));

  @override
  void dispose() {
    for (final l in _linhas) {
      for (final c in l) {
        c.dispose();
      }
    }
    super.dispose();
  }

  List<Parede> get _paredes => [
    for (final l in _linhas)
      Parede(
        largura: Numeros.ler(l[0].text) ?? 0,
        altura: Numeros.ler(l[1].text) ?? 0,
        aberturas: Numeros.ler(l[2].text) ?? 0,
      ),
  ];

  Widget _campo(TextEditingController c, String rotulo, String unidade) => Expanded(
    child: TextField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: rotulo, suffixText: unidade, isDense: true),
      onChanged: (_) => setState(() {}),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final area = Calculo.areaDasParedes(_paredes);
    return AlertDialog(
      title: const Text('Medir por paredes'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Área = largura × altura − portas e janelas'),
              const SizedBox(height: 12),
              for (final (n, l) in _linhas.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      SizedBox(width: 28, child: Text('${n + 1}.')),
                      _campo(l[0], 'Largura', 'm'),
                      const SizedBox(width: 6),
                      _campo(l[1], 'Altura', 'm'),
                      const SizedBox(width: 6),
                      _campo(l[2], 'Aberturas', 'm²'),
                    ],
                  ),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => setState(_novaLinha),
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar parede'),
                ),
              ),
              const SizedBox(height: 8),
              Text('Total: ${Formatos.metros(area)}', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(
          onPressed: area > 0 ? () => Navigator.pop(context, area) : null,
          child: const Text('Usar metragem'),
        ),
      ],
    );
  }
}
