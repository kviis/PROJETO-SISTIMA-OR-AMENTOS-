import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../config/app_config.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

String _hex(Color c) => '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// SVG do símbolo (telhado + chaminé + janela), proporção 120×62.
///
/// É a mesma fonte para o app (flutter_svg) e o PDF (pw.SvgImage),
/// então a marca fica idêntica nos dois.
String simboloSvg({Color telhado = AppColors.amarelo, Color janela = AppColors.branco}) {
  final t = _hex(telhado);
  final j = _hex(janela);
  return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 120 62">'
      '<polyline points="8,56 60,10 112,56" fill="none" stroke="$t" stroke-width="9" '
      'stroke-linejoin="miter" stroke-linecap="square"/>'
      '<rect x="83" y="14" width="9" height="20" fill="$t"/>'
      '<rect x="51" y="33" width="8" height="8" fill="$j"/>'
      '<rect x="61" y="33" width="8" height="8" fill="$j"/>'
      '<rect x="51" y="43" width="8" height="8" fill="$j"/>'
      '<rect x="61" y="43" width="8" height="8" fill="$j"/>'
      '</svg>';
}

/// Fundo onde a marca será aplicada: define as cores usadas.
enum FundoMarca {
  /// Preto: símbolo amarelo, "SILVA" branco, "PINTURAS" amarelo.
  escuro,

  /// Branco: tudo em preto, janela amarela.
  claro,
}

/// Símbolo isolado (ícone).
class SimboloMarca extends StatelessWidget {
  const SimboloMarca({super.key, this.largura = 48, this.fundo = FundoMarca.escuro});

  final double largura;
  final FundoMarca fundo;

  @override
  Widget build(BuildContext context) {
    final escuro = fundo == FundoMarca.escuro;
    return SvgPicture.string(
      simboloSvg(
        telhado: escuro ? AppColors.amarelo : AppColors.preto,
        janela: escuro ? AppColors.branco : AppColors.amarelo,
      ),
      width: largura,
      height: largura * 62 / 120,
      semanticsLabel: AppConfig.nomeApp,
    );
  }
}

/// Logotipo completo: símbolo + "SILVA / PINTURAS" em itálico.
///
/// [altura] controla o tamanho de "SILVA"; o resto é proporcional.
/// [horizontal] coloca o símbolo ao lado do nome (barras e cabeçalhos).
class LogoMarca extends StatelessWidget {
  const LogoMarca({super.key, this.altura = 20, this.fundo = FundoMarca.escuro, this.horizontal = true});

  final double altura;
  final FundoMarca fundo;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final escuro = fundo == FundoMarca.escuro;
    final corNome = escuro ? AppColors.branco : AppColors.preto;
    final corSub = escuro ? AppColors.amarelo : AppColors.preto;

    final nome = Transform(
      transform: Matrix4.skewX(-0.18),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: horizontal ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Text(
            'SILVA',
            style: TextStyle(
              fontFamily: AppFonts.marca,
              fontSize: altura,
              height: 1,
              color: corNome,
              letterSpacing: -altura * 0.02,
            ),
          ),
          Text(
            'PINTURAS',
            style: TextStyle(
              fontFamily: AppFonts.marca,
              fontSize: altura * 0.42,
              height: 1.2,
              color: corSub,
              letterSpacing: altura * 0.14,
            ),
          ),
        ],
      ),
    );

    final simbolo = SimboloMarca(largura: altura * (horizontal ? 2.2 : 3), fundo: fundo);

    return Semantics(
      label: AppConfig.nomeApp,
      excludeSemantics: true,
      child: horizontal
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                simbolo,
                SizedBox(width: altura * 0.5),
                nome,
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                simbolo,
                SizedBox(height: altura * 0.2),
                nome,
              ],
            ),
    );
  }
}
