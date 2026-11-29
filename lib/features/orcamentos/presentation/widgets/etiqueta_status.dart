import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/orcamento.dart';

/// Etiqueta colorida do status do trabalho.
class EtiquetaStatus extends StatelessWidget {
  const EtiquetaStatus(this.status, {super.key});

  final StatusOrcamento status;

  @override
  Widget build(BuildContext context) {
    final (fundo, cor) = switch (status) {
      StatusOrcamento.enviado => (AppColors.amareloClaro, AppColors.preto),
      StatusOrcamento.fechado => (AppColors.amarelo, AppColors.preto),
      StatusOrcamento.emAndamento => (AppColors.grafite, AppColors.branco),
      StatusOrcamento.concluido => (AppColors.preto, AppColors.amarelo),
      StatusOrcamento.recusado => (const Color(0xFFE0E0E0), AppColors.textoSecundario),
    };
    return Etiqueta(status.rotulo, fundo: fundo, cor: cor);
  }
}
