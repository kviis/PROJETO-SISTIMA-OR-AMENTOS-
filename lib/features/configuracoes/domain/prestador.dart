import 'dart:typed_data';

/// Dados do prestador que aparecem no PDF (usuário único do sistema).
class Prestador {
  const Prestador({
    this.id = 1,
    this.nomePrestador = '',
    this.documento = '',
    this.telefone = '',
    this.email = '',
    this.logo,
    this.assinatura,
  });

  /// Sempre 1: há um único prestador.
  final int id;
  final String nomePrestador;
  final String documento;
  final String telefone;
  final String email;

  /// Logo personalizada (imagem). Se null, o PDF usa a marca padrão.
  final Uint8List? logo;
  final Uint8List? assinatura;
}
