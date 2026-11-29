import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../../../core/utils/formatos.dart';
import '../../configuracoes/configuracoes_providers.dart';
import '../orcamentos_providers.dart';
import '../pdf/nota_pdf.dart';

final _fontesPdfProvider = FutureProvider<FontesPdf>((ref) => FontesPdf.carregar());

/// Pré-visualização da Nota de Detalhamento, com imprimir e compartilhar
/// (WhatsApp, e-mail etc., conforme o aparelho).
class NotaPdfPage extends ConsumerStatefulWidget {
  const NotaPdfPage({super.key, required this.orcamentoId});

  final int orcamentoId;

  @override
  ConsumerState<NotaPdfPage> createState() => _NotaPdfPageState();
}

class _NotaPdfPageState extends ConsumerState<NotaPdfPage> {
  /// Data e hora de geração, fixada ao abrir a tela.
  final _geradoEm = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final orcamento = ref.watch(orcamentoProvider(widget.orcamentoId));
    final prestador = ref.watch(prestadorProvider);
    final fontes = ref.watch(_fontesPdfProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Nota de detalhamento')),
      body: switch ((orcamento, prestador, fontes)) {
        (AsyncData(value: final oc), AsyncData(value: final p), AsyncData(value: final f)) => PdfPreview(
          pdfFileName: 'nota_detalhamento_${Formatos.numeroDocumento(widget.orcamentoId)}.pdf',
          canChangePageFormat: false,
          canChangeOrientation: false,
          canDebug: false,
          build: (_) => gerarNotaPdf(oc, p, fontes: f, geradoEm: _geradoEm),
        ),
        (AsyncError(:final error), _, _) ||
        (_, AsyncError(:final error), _) ||
        (_, _, AsyncError(:final error)) => Center(child: Text('Erro ao gerar o PDF: $error')),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
