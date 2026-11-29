enum TipoCliente {
  residencial('Residencial'),
  empresarial('Empresarial');

  const TipoCliente(this.rotulo);
  final String rotulo;
}

/// Cliente (pessoa ou empresa) atendido pelo prestador.
///
/// `id == 0` indica um cliente ainda não salvo.
class Cliente {
  Cliente({
    this.id = 0,
    required this.nome,
    this.tipo = TipoCliente.residencial,
    this.telefone = '',
    this.endereco = '',
    this.observacoes = '',
    DateTime? criadoEm,
  }) : criadoEm = criadoEm ?? DateTime.now();

  final int id;
  final String nome;
  final TipoCliente tipo;
  final String telefone;
  final String endereco;
  final String observacoes;
  final DateTime criadoEm;

  bool get novo => id == 0;

  Cliente copyWith({String? nome, TipoCliente? tipo, String? telefone, String? endereco, String? observacoes}) =>
      Cliente(
        id: id,
        nome: nome ?? this.nome,
        tipo: tipo ?? this.tipo,
        telefone: telefone ?? this.telefone,
        endereco: endereco ?? this.endereco,
        observacoes: observacoes ?? this.observacoes,
        criadoEm: criadoEm,
      );
}
