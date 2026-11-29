enum CategoriaServico {
  pintura('Pinturas (tinta esmalte)'),
  textura('Texturas');

  const CategoriaServico(this.rotulo);
  final String rotulo;
}

/// Serviço do catálogo, cobrado por m².
///
/// [precoM2] é só a mão de obra: o material é fornecido pelo cliente.
class Servico {
  const Servico({
    this.id = 0,
    required this.nome,
    required this.categoria,
    this.descricao = '',
    this.precoM2 = 0,
    this.ativo = true,
  });

  final int id;
  final String nome;
  final CategoriaServico categoria;
  final String descricao;
  final double precoM2;
  final bool ativo;

  bool get temPreco => precoM2 > 0;

  Servico copyWith({String? nome, CategoriaServico? categoria, String? descricao, double? precoM2, bool? ativo}) =>
      Servico(
        id: id,
        nome: nome ?? this.nome,
        categoria: categoria ?? this.categoria,
        descricao: descricao ?? this.descricao,
        precoM2: precoM2 ?? this.precoM2,
        ativo: ativo ?? this.ativo,
      );
}

/// Catálogo inicial do escopo. Preços começam em zero e são
/// definidos pelo prestador na Tabela de Preços.
const catalogoInicial = <Servico>[
  Servico(
    nome: 'Massa corrida',
    categoria: CategoriaServico.pintura,
    descricao: 'Aplicação de massa para nivelar a parede',
  ),
  Servico(
    nome: 'Preparação de parede virgem',
    categoria: CategoriaServico.pintura,
    descricao: 'Preparo de parede nova antes da pintura',
  ),
  Servico(
    nome: 'Pintura simples + selador',
    categoria: CategoriaServico.pintura,
    descricao: 'Selador e demãos de tinta esmalte',
  ),
  Servico(
    nome: 'Serviço completo',
    categoria: CategoriaServico.pintura,
    descricao: 'Massa corrida + selador + pintura',
  ),
  Servico(
    nome: 'Cimento queimado',
    categoria: CategoriaServico.textura,
    descricao: 'Acabamento com efeito de cimento queimado',
  ),
  Servico(nome: 'Textura crepe', categoria: CategoriaServico.textura, descricao: 'Textura com relevo tipo crepe'),
  Servico(nome: 'Efeito mármore', categoria: CategoriaServico.textura, descricao: 'Acabamento que imita mármore'),
  Servico(nome: 'Efeito rocha', categoria: CategoriaServico.textura, descricao: 'Acabamento que imita pedra'),
];
