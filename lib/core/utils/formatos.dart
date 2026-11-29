import 'package:intl/intl.dart';

import '../config/app_config.dart';

/// Formatação padrão (pt-BR) usada em todo o app e no PDF.
abstract final class Formatos {
  static final _moeda = NumberFormat.currency(locale: AppConfig.locale, symbol: r'R$');
  static final _numero = NumberFormat('#,##0.##', AppConfig.locale);

  /// R$ 1.234,56
  static String moeda(double v) => _moeda.format(v);

  /// 12,5 m²
  static String metros(double v) => '${_numero.format(v)} m²';

  /// 28/11/2026
  static String data(DateTime d) => DateFormat('dd/MM/yyyy', AppConfig.locale).format(d);

  /// 28/11/2026 às 14:30
  static String dataHora(DateTime d) => DateFormat("dd/MM/yyyy 'às' HH:mm", AppConfig.locale).format(d);

  /// 14:30
  static String hora(DateTime d) => DateFormat('HH:mm', AppConfig.locale).format(d);

  /// novembro de 2026
  static String mesAno(DateTime d) => DateFormat("MMMM 'de' y", AppConfig.locale).format(d);

  /// 0001
  static String numeroDocumento(int id) => id.toString().padLeft(4, '0');
}

/// Conversão de texto digitado em número.
abstract final class Numeros {
  /// Aceita "12,5", "12.5", "1.234,56" e "R$ 30". Retorna null se inválido.
  static double? ler(String texto) {
    final t = texto.trim().replaceAll(r'R$', '').replaceAll(' ', '');
    if (t.isEmpty) return null;
    final normal = t.contains(',') ? t.replaceAll('.', '').replaceAll(',', '.') : t;
    return double.tryParse(normal);
  }

  /// Valor para preencher um campo de texto ("12,5"; inteiros sem casas).
  static String paraCampo(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString().replaceAll('.', ',');

  /// Arredonda para centavos.
  static double centavos(double v) => (v * 100).roundToDouble() / 100;
}
