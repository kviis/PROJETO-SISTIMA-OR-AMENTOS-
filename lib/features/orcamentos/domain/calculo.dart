import '../../../core/utils/formatos.dart';

/// Regras de cálculo do orçamento, independentes da interface.
///
/// Regra do escopo: valor = metragem × preço por m², sem valor mínimo.
/// O material é do cliente; o preço por m² cobre só a mão de obra.
/// O desconto é opcional e definido pelo prestador.
abstract final class Calculo {
  /// Subtotal de um item: metragem × preço por m².
  static double subtotalItem(double metragem, double precoM2) => Numeros.centavos(metragem * precoM2);

  /// Soma a área útil das paredes, em m².
  static double areaDasParedes(Iterable<Parede> paredes) =>
      Numeros.centavos(paredes.fold(0.0, (soma, p) => soma + p.area));

  /// Subtotal, desconto em reais e total.
  ///
  /// [desconto] é em reais, ou em porcentagem se [percentual] for true.
  /// O desconto nunca passa do subtotal, então o total nunca fica negativo.
  static ResumoValores totais(
    Iterable<({double metragem, double precoM2})> itens, {
    double desconto = 0,
    bool percentual = false,
  }) {
    final subtotal = Numeros.centavos(itens.fold(0.0, (s, i) => s + subtotalItem(i.metragem, i.precoM2)));
    var d = percentual ? subtotal * desconto / 100 : desconto;
    d = Numeros.centavos(d.clamp(0, subtotal).toDouble());
    return ResumoValores(subtotal: subtotal, desconto: d, total: Numeros.centavos(subtotal - d));
  }

  /// Valores de cada parcela. A última absorve a diferença de centavos,
  /// para a soma bater exatamente com o total.
  static List<double> parcelas(double total, int quantidade) {
    if (quantidade <= 1) return [total];
    final base = Numeros.centavos(total / quantidade);
    final ultima = Numeros.centavos(total - base * (quantidade - 1));
    return [...List.filled(quantidade - 1, base), ultima];
  }
}

/// Uma parede medida em largura × altura, com portas/janelas a descontar.
class Parede {
  const Parede({required this.largura, required this.altura, this.aberturas = 0});

  final double largura;
  final double altura;

  /// Área total de portas e janelas desta parede, em m².
  final double aberturas;

  double get area {
    final a = largura * altura - aberturas;
    return a < 0 ? 0 : a;
  }
}

class ResumoValores {
  const ResumoValores({required this.subtotal, required this.desconto, required this.total});

  final double subtotal;

  /// Desconto efetivo em reais.
  final double desconto;
  final double total;
}
