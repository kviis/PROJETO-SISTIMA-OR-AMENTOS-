import 'formatos.dart';

/// Validadores reutilizáveis para TextFormField.
/// Cada um retorna a mensagem de erro, ou null se o valor é válido.
abstract final class Validadores {
  static String? obrigatorio(String? v, [String mensagem = 'Campo obrigatório']) =>
      (v ?? '').trim().isEmpty ? mensagem : null;

  static String? numeroPositivo(String? v, [String mensagem = 'Informe um valor maior que zero']) {
    final n = Numeros.ler(v ?? '');
    return n == null || n <= 0 ? mensagem : null;
  }

  /// Campo opcional: vazio é válido; se preenchido, precisa ser número ≥ 0.
  static String? numeroOpcional(String? v, {double? maximo}) {
    if ((v ?? '').trim().isEmpty) return null;
    final n = Numeros.ler(v!);
    if (n == null || n < 0) return 'Valor inválido';
    if (maximo != null && n > maximo) return 'Máximo ${Numeros.paraCampo(maximo)}';
    return null;
  }
}
