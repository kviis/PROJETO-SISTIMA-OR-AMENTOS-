import 'package:flutter_test/flutter_test.dart';
import 'package:sistema_precificador/features/orcamentos/domain/calculo.dart';

void main() {
  group('Parede', () {
    test('área = largura × altura − aberturas, nunca negativa', () {
      expect(const Parede(largura: 4, altura: 2.8, aberturas: 1.6).area, closeTo(9.6, 1e-9));
      expect(const Parede(largura: 1, altura: 1, aberturas: 5).area, 0);
    });

    test('soma de paredes arredonda a centavos', () {
      final a = Calculo.areaDasParedes(const [
        Parede(largura: 3.33, altura: 2.7), // 8,991
        Parede(largura: 4.1, altura: 2.7, aberturas: 2.1), // 8,97
      ]);
      expect(a, 17.96);
    });
  });

  group('Totais', () {
    final itens = [(metragem: 30.0, precoM2: 12.5), (metragem: 12.4, precoM2: 45.0)]; // 375 + 558

    test('valor = metragem × preço, sem valor mínimo', () {
      expect(Calculo.totais(itens).total, 933);
      expect(Calculo.totais([(metragem: 0.5, precoM2: 10.0)]).total, 5);
    });

    test('desconto em reais e em porcentagem', () {
      expect(Calculo.totais(itens, desconto: 33).total, 900);
      final p = Calculo.totais(itens, desconto: 10, percentual: true);
      expect(p.desconto, 93.3);
      expect(p.total, 839.7);
    });

    test('desconto limitado entre zero e o subtotal', () {
      expect(Calculo.totais(itens, desconto: 5000).total, 0);
      expect(Calculo.totais(itens, desconto: -10).total, 933);
    });
  });

  group('Parcelas', () {
    test('a soma das parcelas bate com o total', () {
      final p = Calculo.parcelas(100, 3);
      expect(p, [33.33, 33.33, 33.34]);
      expect(p.fold(0.0, (a, b) => a + b), closeTo(100, 1e-9));
      expect(Calculo.parcelas(3005.80, 3), [1001.93, 1001.93, 1001.94]);
    });

    test('à vista é uma parcela só', () => expect(Calculo.parcelas(250, 1), [250]));
  });
}
