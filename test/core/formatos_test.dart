import 'package:flutter_test/flutter_test.dart';
import 'package:sistema_precificador/core/utils/formatos.dart';
import 'package:sistema_precificador/core/utils/validadores.dart';

import '../helpers.dart';

void main() {
  setUpAll(prepararLocale);

  test('lê números com vírgula ou ponto', () {
    expect(Numeros.ler('12,5'), 12.5);
    expect(Numeros.ler('12.5'), 12.5);
    expect(Numeros.ler('1.234,56'), 1234.56);
    expect(Numeros.ler(r'R$ 30'), 30);
    expect(Numeros.ler(''), isNull);
    expect(Numeros.ler('abc'), isNull);
  });

  test('formata moeda, metros e documento', () {
    expect(Formatos.moeda(1234.5), 'R\$ 1.234,50');
    expect(Formatos.metros(12.5), '12,5 m²');
    expect(Formatos.numeroDocumento(7), '0007');
  });

  test('validadores', () {
    expect(Validadores.obrigatorio('  '), isNotNull);
    expect(Validadores.numeroPositivo('0'), isNotNull);
    expect(Validadores.numeroPositivo('2,5'), isNull);
    expect(Validadores.numeroOpcional(''), isNull);
    expect(Validadores.numeroOpcional('120', maximo: 100), isNotNull);
  });
}
