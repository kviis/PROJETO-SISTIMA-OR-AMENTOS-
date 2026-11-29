import 'package:material_ui/material_ui.dart';

/// Paleta da marca Silva Pinturas (proposta A).
///
/// Use sempre estas constantes em vez de cores soltas no código.
abstract final class AppColors {
  static const preto = Color(0xFF0F0F0F);
  static const grafite = Color(0xFF2A2A2A);
  static const grafiteClaro = Color(0xFF1E1E1E);
  static const amarelo = Color(0xFFF5B800);
  static const amareloClaro = Color(0xFFFFF1C2);
  static const branco = Color(0xFFFFFFFF);
  static const fundo = Color(0xFFF4F4F4);

  /// Textos secundários sobre fundo claro (contraste ≥ 4.5:1).
  static const textoSecundario = Color(0xFF4A4A4A);

  /// Textos secundários sobre fundo escuro.
  static const textoSecundarioEscuro = Color(0xFFCFCFCF);

  static const borda = Color(0xFFBDBDBD);
  static const erro = Color(0xFFB3261E);
}
