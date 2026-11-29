import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:material_ui/material_ui.dart';

/// Área para desenhar a assinatura com o dedo ou o mouse. Retorna um PNG.
Future<Uint8List?> desenharAssinatura(BuildContext context) =>
    showDialog<Uint8List>(context: context, builder: (_) => const AssinaturaDialog());

class AssinaturaDialog extends StatefulWidget {
  const AssinaturaDialog({super.key});

  @override
  State<AssinaturaDialog> createState() => _AssinaturaDialogState();
}

class _AssinaturaDialogState extends State<AssinaturaDialog> {
  final _chave = GlobalKey();
  final List<List<Offset>> _tracos = [];

  Future<void> _confirmar() async {
    final boundary = _chave.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final imagem = await boundary.toImage(pixelRatio: 3);
    final bytes = await imagem.toByteData(format: ui.ImageByteFormat.png);
    if (mounted) Navigator.pop(context, bytes!.buffer.asUint8List());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Desenhe sua assinatura'),
      content: SizedBox(
        width: 480,
        height: 200,
        child: DecoratedBox(
          decoration: BoxDecoration(border: Border.all(color: Colors.black26)),
          child: RepaintBoundary(
            key: _chave,
            child: GestureDetector(
              onPanStart: (d) => setState(() => _tracos.add([d.localPosition])),
              onPanUpdate: (d) => setState(() => _tracos.last.add(d.localPosition)),
              child: CustomPaint(painter: _PintorAssinatura(_tracos), size: Size.infinite),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => setState(_tracos.clear), child: const Text('Limpar')),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: _tracos.isEmpty ? null : _confirmar, child: const Text('Usar assinatura')),
      ],
    );
  }
}

class _PintorAssinatura extends CustomPainter {
  _PintorAssinatura(this.tracos);

  final List<List<Offset>> tracos;

  @override
  void paint(Canvas canvas, Size size) {
    // Fundo transparente: no PDF a assinatura fica sobre a linha.
    final pincel = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final t in tracos) {
      final caminho = Path()..moveTo(t.first.dx, t.first.dy);
      for (final p in t.skip(1)) {
        caminho.lineTo(p.dx, p.dy);
      }
      if (t.length == 1) caminho.lineTo(t.first.dx + 0.1, t.first.dy);
      canvas.drawPath(caminho, pincel);
    }
  }

  @override
  bool shouldRepaint(_PintorAssinatura old) => true;
}
