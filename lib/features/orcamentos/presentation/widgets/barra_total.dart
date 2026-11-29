import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/utils/formatos.dart';
import '../../domain/calculo.dart';

/// Barra inferior preta com o total do orçamento e a ação principal.
class BarraTotal extends StatelessWidget {
  const BarraTotal({super.key, required this.totais, required this.onGerarPdf});

  final ResumoValores totais;
  final VoidCallback onGerarPdf;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.preto,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      totais.desconto > 0
                          ? 'Subtotal ${Formatos.moeda(totais.subtotal)} · desconto ${Formatos.moeda(totais.desconto)}'
                          : 'Total',
                      style: const TextStyle(color: AppColors.textoSecundarioEscuro, fontSize: 12),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        Formatos.moeda(totais.total),
                        maxLines: 1,
                        style: const TextStyle(fontFamily: AppFonts.marca, color: AppColors.amarelo, fontSize: 24),
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: onGerarPdf,
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text('Gerar PDF'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
