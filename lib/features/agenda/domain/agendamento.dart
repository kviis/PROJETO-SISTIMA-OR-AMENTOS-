enum TipoCompromisso {
  visitaOrcamento('Visita para orçamento'),
  execucao('Execução do serviço');

  const TipoCompromisso(this.rotulo);
  final String rotulo;
}

/// Compromisso na agenda (RF08).
class Agendamento {
  const Agendamento({
    this.id = 0,
    this.clienteId,
    required this.nome,
    this.local = '',
    this.telefone = '',
    required this.dataHora,
    this.tipo = TipoCompromisso.visitaOrcamento,
    this.observacoes = '',
    this.concluido = false,
  });

  final int id;

  /// Cliente cadastrado, se houver (a visita pode ser para alguém novo).
  final int? clienteId;
  final String nome;
  final String local;
  final String telefone;
  final DateTime dataHora;
  final TipoCompromisso tipo;
  final String observacoes;
  final bool concluido;

  Agendamento copyWith({bool? concluido}) => Agendamento(
    id: id,
    clienteId: clienteId,
    nome: nome,
    local: local,
    telefone: telefone,
    dataHora: dataHora,
    tipo: tipo,
    observacoes: observacoes,
    concluido: concluido ?? this.concluido,
  );
}
