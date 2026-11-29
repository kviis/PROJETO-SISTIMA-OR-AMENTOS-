import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:vector_math/vector_math_64.dart' show Matrix4;

import '../../../core/brand/marca.dart';
import '../../../core/config/app_config.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatos.dart';
import '../../configuracoes/domain/prestador.dart';
import '../domain/calculo.dart';
import '../domain/orcamento.dart';

/// Fontes embutidas no PDF (cobrem acentos, símbolos e emojis comuns do português).
class FontesPdf {
  const FontesPdf({required this.texto, required this.negrito, required this.marca});

  final pw.Font texto;
  final pw.Font negrito;
  final pw.Font marca;

  static Future<FontesPdf> carregar() async {
    Future<pw.Font> ttf(String arquivo) async => pw.Font.ttf(await rootBundle.load('assets/fonts/$arquivo'));
    return FontesPdf(
      texto: await ttf('Inter-Regular.ttf'),
      negrito: await ttf('Inter-Bold.ttf'),
      marca: await ttf('ArchivoBlack-Regular.ttf'),
    );
  }
}

const _cinza = PdfColor.fromInt(0xFF4A4A4A);
const _linha = PdfColor.fromInt(0xFFD6D6D6);

/// Gera a Nota de Detalhamento (RF03) em layout neutro com a marca em preto.
///
/// [geradoEm] é a data/hora impressa no rodapé (padrão: agora).
Future<Uint8List> gerarNotaPdf(
  OrcamentoDetalhado oc,
  Prestador prestador, {
  required FontesPdf fontes,
  DateTime? geradoEm,
}) {
  final o = oc.orcamento;
  final totais = oc.totais;
  final momento = geradoEm ?? DateTime.now();
  final nomePrestador = prestador.nomePrestador.isEmpty ? AppConfig.nomeApp : prestador.nomePrestador;

  final doc = pw.Document(
    title: 'Nota de Detalhamento Nº ${Formatos.numeroDocumento(o.id)}',
    author: nomePrestador,
    theme: pw.ThemeData.withFont(
      base: fontes.texto,
      bold: fontes.negrito,
    ).copyWith(defaultTextStyle: pw.TextStyle(font: fontes.texto, fontSize: 10)),
  );

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      header: (ctx) => ctx.pageNumber == 1 ? _cabecalho(oc, prestador, nomePrestador, fontes) : pw.SizedBox(),
      footer: (ctx) => pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text('PDF gerado em ${Formatos.dataHora(momento)}', style: const pw.TextStyle(fontSize: 8, color: _cinza)),
          pw.Text(
            'Página ${ctx.pageNumber} de ${ctx.pagesCount}',
            style: const pw.TextStyle(fontSize: 8, color: _cinza),
          ),
        ],
      ),
      build: (ctx) => [
        _secao('Cliente', [
          _rotuloValor('Nome', oc.cliente.nome),
          _rotuloValor('Tipo', oc.cliente.tipo.rotulo),
          if (oc.cliente.telefone.isNotEmpty) _rotuloValor('Telefone', oc.cliente.telefone),
          _rotuloValor('Local do serviço', oc.localServico.isEmpty ? 'A definir' : oc.localServico),
        ]),
        _secao('Serviços', [
          _tabelaItens(oc.itens),
          pw.SizedBox(height: 8),
          _quadroTotais(o, totais),
          pw.Text(
            'Material fornecido pelo cliente. Valores referentes à mão de obra.',
            style: const pw.TextStyle(fontSize: 8, color: _cinza),
          ),
        ]),
        _secao('Prazos e pagamento', [
          _rotuloValor(
            'Prazo de conclusão do serviço',
            o.prazoConclusao == null ? 'A combinar' : Formatos.data(o.prazoConclusao!),
          ),
          _rotuloValor('Prazo de pagamento', o.prazoPagamento.isEmpty ? 'A combinar' : o.prazoPagamento),
          _rotuloValor('Forma de pagamento', _textoForma(o, totais.total)),
          _rotuloValor('Formas aceitas', 'Pix, dinheiro ou cartão de crédito parcelado'),
        ]),
        if (o.observacoes.isNotEmpty) _secao('Observações', [pw.Text(o.observacoes)]),
        pw.SizedBox(height: 40),
        _assinatura(prestador, nomePrestador),
      ],
    ),
  );

  return doc.save();
}

String _textoForma(Orcamento o, double total) => switch (o.formaPagamento) {
  FormaPagamento.cartaoCredito when o.parcelas > 1 =>
    'Cartão de crédito em ${o.parcelas}x de ${Formatos.moeda(Calculo.parcelas(total, o.parcelas).first)}',
  FormaPagamento.cartaoCredito => 'Cartão de crédito à vista',
  final f => f.rotulo,
};

pw.Widget _cabecalho(OrcamentoDetalhado oc, Prestador p, String nome, FontesPdf fontes) {
  final logo = p.logo == null
      ? _marcaPadrao(fontes)
      : pw.SizedBox(width: 80, height: 60, child: pw.Image(pw.MemoryImage(p.logo!), fit: pw.BoxFit.contain));

  return pw.Container(
    padding: const pw.EdgeInsets.only(bottom: 10),
    decoration: const pw.BoxDecoration(
      border: pw.Border(bottom: pw.BorderSide(color: _linha)),
    ),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        logo,
        pw.SizedBox(width: 14),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(nome, style: const pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12)),
              if (p.documento.isNotEmpty) pw.Text('CPF/CNPJ: ${p.documento}'),
              if (p.telefone.isNotEmpty) pw.Text('Telefone: ${p.telefone}'),
              if (p.email.isNotEmpty) pw.Text(p.email),
            ],
          ),
        ),
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.end,
          children: [
            pw.Text('NOTA DE DETALHAMENTO', style: pw.TextStyle(font: fontes.marca, fontSize: 11)),
            pw.Text('Nº ${Formatos.numeroDocumento(oc.orcamento.id)}'),
            pw.Text('Emitido em ${Formatos.data(oc.orcamento.criadoEm)}', style: const pw.TextStyle(color: _cinza)),
          ],
        ),
      ],
    ),
  );
}

/// Marca Silva Pinturas em preto (símbolo + nome em itálico).
pw.Widget _marcaPadrao(FontesPdf fontes) {
  return pw.Row(
    children: [
      pw.SvgImage(
        svg: simboloSvg(telhado: AppColors.preto, janela: AppColors.preto),
        width: 44,
      ),
      pw.SizedBox(width: 6),
      pw.Transform(
        // Inclinação do logotipo (no PDF o eixo Y cresce para cima).
        transform: Matrix4.skewX(0.18),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('SILVA', style: pw.TextStyle(font: fontes.marca, fontSize: 18, lineSpacing: 0)),
            pw.Text('PINTURAS', style: pw.TextStyle(font: fontes.marca, fontSize: 7.5, letterSpacing: 2.4)),
          ],
        ),
      ),
    ],
  );
}

pw.Widget _secao(String titulo, List<pw.Widget> filhos) => pw.Column(
  crossAxisAlignment: pw.CrossAxisAlignment.start,
  children: [
    pw.SizedBox(height: 14),
    pw.Text(
      titulo.toUpperCase(),
      style: const pw.TextStyle(fontSize: 9, color: _cinza, fontWeight: pw.FontWeight.bold),
    ),
    pw.Divider(color: _linha, height: 6),
    ...filhos,
  ],
);

pw.Widget _rotuloValor(String rotulo, String valor) => pw.Padding(
  padding: const pw.EdgeInsets.only(bottom: 3),
  child: pw.RichText(
    text: pw.TextSpan(
      children: [
        pw.TextSpan(
          text: '$rotulo: ',
          style: const pw.TextStyle(fontWeight: pw.FontWeight.bold),
        ),
        pw.TextSpan(text: valor),
      ],
    ),
  ),
);

pw.Widget _tabelaItens(List<ItemOrcamento> itens) => pw.TableHelper.fromTextArray(
  headers: ['Serviço', 'Metragem', 'Preço por m²', 'Valor'],
  data: [
    for (final i in itens)
      [i.nomeServico, Formatos.metros(i.metragem), Formatos.moeda(i.precoM2), Formatos.moeda(i.subtotal)],
  ],
  border: null,
  headerStyle: const pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
  headerDecoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide())),
  rowDecoration: const pw.BoxDecoration(
    border: pw.Border(bottom: pw.BorderSide(color: _linha, width: 0.5)),
  ),
  cellAlignments: {
    0: pw.Alignment.centerLeft,
    1: pw.Alignment.centerRight,
    2: pw.Alignment.centerRight,
    3: pw.Alignment.centerRight,
  },
  columnWidths: {
    0: const pw.FlexColumnWidth(3),
    1: const pw.FlexColumnWidth(1.2),
    2: const pw.FlexColumnWidth(1.3),
    3: const pw.FlexColumnWidth(1.3),
  },
);

pw.Widget _quadroTotais(Orcamento o, ResumoValores t) => pw.Align(
  alignment: pw.Alignment.centerRight,
  child: pw.SizedBox(
    width: 220,
    child: pw.Column(
      children: [
        _linhaTotal('Subtotal', Formatos.moeda(t.subtotal)),
        if (t.desconto > 0)
          _linhaTotal(
            o.descontoPercentual ? 'Desconto (${Numeros.paraCampo(o.desconto)}%)' : 'Desconto',
            '- ${Formatos.moeda(t.desconto)}',
          ),
        pw.Divider(height: 6),
        _linhaTotal('TOTAL', Formatos.moeda(t.total), destaque: true),
      ],
    ),
  ),
);

pw.Widget _linhaTotal(String rotulo, String valor, {bool destaque = false}) {
  final estilo = destaque ? const pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12) : const pw.TextStyle();
  return pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 2),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(rotulo, style: estilo),
        pw.Text(valor, style: estilo),
      ],
    ),
  );
}

pw.Widget _assinatura(Prestador p, String nome) => pw.Center(
  child: pw.Column(
    children: [
      pw.SizedBox(
        height: 50,
        child: p.assinatura == null ? null : pw.Image(pw.MemoryImage(p.assinatura!), fit: pw.BoxFit.contain),
      ),
      pw.Container(width: 240, height: 0.8, color: PdfColors.black),
      pw.SizedBox(height: 3),
      pw.Text(nome),
      pw.Text('Assinatura do prestador', style: const pw.TextStyle(fontSize: 8, color: _cinza)),
    ],
  ),
);
