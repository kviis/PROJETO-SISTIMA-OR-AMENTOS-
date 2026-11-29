// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClientesTable extends Clientes with TableInfo<$ClientesTable, Cliente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoCliente, String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(TipoCliente.residencial.name),
  ).withConverter<TipoCliente>($ClientesTable.$convertertipo);
  static const VerificationMeta _telefoneMeta = const VerificationMeta('telefone');
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _enderecoMeta = const VerificationMeta('endereco');
  @override
  late final GeneratedColumn<String> endereco = GeneratedColumn<String>(
    'endereco',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _observacoesMeta = const VerificationMeta('observacoes');
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta('criadoEm');
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, tipo, telefone, endereco, observacoes, criadoEm];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes';
  @override
  VerificationContext validateIntegrity(Insertable<Cliente> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('telefone')) {
      context.handle(_telefoneMeta, telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta));
    }
    if (data.containsKey('endereco')) {
      context.handle(_enderecoMeta, endereco.isAcceptableOrUnknown(data['endereco']!, _enderecoMeta));
    }
    if (data.containsKey('observacoes')) {
      context.handle(_observacoesMeta, observacoes.isAcceptableOrUnknown(data['observacoes']!, _observacoesMeta));
    }
    if (data.containsKey('criado_em')) {
      context.handle(_criadoEmMeta, criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cliente map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cliente(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      tipo: $ClientesTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}tipo'])!,
      ),
      telefone: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}telefone'])!,
      endereco: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}endereco'])!,
      observacoes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}observacoes'])!,
      criadoEm: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}criado_em'])!,
    );
  }

  @override
  $ClientesTable createAlias(String alias) {
    return $ClientesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoCliente, String, String> $convertertipo = const EnumNameConverter<TipoCliente>(
    TipoCliente.values,
  );
}

class ClientesCompanion extends UpdateCompanion<Cliente> {
  final Value<int> id;
  final Value<String> nome;
  final Value<TipoCliente> tipo;
  final Value<String> telefone;
  final Value<String> endereco;
  final Value<String> observacoes;
  final Value<DateTime> criadoEm;
  const ClientesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.tipo = const Value.absent(),
    this.telefone = const Value.absent(),
    this.endereco = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  });
  ClientesCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    this.tipo = const Value.absent(),
    this.telefone = const Value.absent(),
    this.endereco = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.criadoEm = const Value.absent(),
  }) : nome = Value(nome);
  static Insertable<Cliente> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? tipo,
    Expression<String>? telefone,
    Expression<String>? endereco,
    Expression<String>? observacoes,
    Expression<DateTime>? criadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (tipo != null) 'tipo': tipo,
      if (telefone != null) 'telefone': telefone,
      if (endereco != null) 'endereco': endereco,
      if (observacoes != null) 'observacoes': observacoes,
      if (criadoEm != null) 'criado_em': criadoEm,
    });
  }

  ClientesCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<TipoCliente>? tipo,
    Value<String>? telefone,
    Value<String>? endereco,
    Value<String>? observacoes,
    Value<DateTime>? criadoEm,
  }) {
    return ClientesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      tipo: tipo ?? this.tipo,
      telefone: telefone ?? this.telefone,
      endereco: endereco ?? this.endereco,
      observacoes: observacoes ?? this.observacoes,
      criadoEm: criadoEm ?? this.criadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>($ClientesTable.$convertertipo.toSql(tipo.value));
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (endereco.present) {
      map['endereco'] = Variable<String>(endereco.value);
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('tipo: $tipo, ')
          ..write('telefone: $telefone, ')
          ..write('endereco: $endereco, ')
          ..write('observacoes: $observacoes, ')
          ..write('criadoEm: $criadoEm')
          ..write(')'))
        .toString();
  }
}

class $ServicosTable extends Servicos with TableInfo<$ServicosTable, Servico> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServicosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 120),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CategoriaServico, String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<CategoriaServico>($ServicosTable.$convertercategoria);
  static const VerificationMeta _descricaoMeta = const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _precoM2Meta = const VerificationMeta('precoM2');
  @override
  late final GeneratedColumn<double> precoM2 = GeneratedColumn<double>(
    'preco_m2',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("ativo" IN (0, 1))'),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, categoria, descricao, precoM2, ativo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'servicos';
  @override
  VerificationContext validateIntegrity(Insertable<Servico> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta, descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('preco_m2')) {
      context.handle(_precoM2Meta, precoM2.isAcceptableOrUnknown(data['preco_m2']!, _precoM2Meta));
    }
    if (data.containsKey('ativo')) {
      context.handle(_ativoMeta, ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Servico map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Servico(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      categoria: $ServicosTable.$convertercategoria.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}categoria'])!,
      ),
      descricao: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      precoM2: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}preco_m2'])!,
      ativo: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}ativo'])!,
    );
  }

  @override
  $ServicosTable createAlias(String alias) {
    return $ServicosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CategoriaServico, String, String> $convertercategoria =
      const EnumNameConverter<CategoriaServico>(CategoriaServico.values);
}

class ServicosCompanion extends UpdateCompanion<Servico> {
  final Value<int> id;
  final Value<String> nome;
  final Value<CategoriaServico> categoria;
  final Value<String> descricao;
  final Value<double> precoM2;
  final Value<bool> ativo;
  const ServicosCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.categoria = const Value.absent(),
    this.descricao = const Value.absent(),
    this.precoM2 = const Value.absent(),
    this.ativo = const Value.absent(),
  });
  ServicosCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required CategoriaServico categoria,
    this.descricao = const Value.absent(),
    this.precoM2 = const Value.absent(),
    this.ativo = const Value.absent(),
  }) : nome = Value(nome),
       categoria = Value(categoria);
  static Insertable<Servico> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? categoria,
    Expression<String>? descricao,
    Expression<double>? precoM2,
    Expression<bool>? ativo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (categoria != null) 'categoria': categoria,
      if (descricao != null) 'descricao': descricao,
      if (precoM2 != null) 'preco_m2': precoM2,
      if (ativo != null) 'ativo': ativo,
    });
  }

  ServicosCompanion copyWith({
    Value<int>? id,
    Value<String>? nome,
    Value<CategoriaServico>? categoria,
    Value<String>? descricao,
    Value<double>? precoM2,
    Value<bool>? ativo,
  }) {
    return ServicosCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      categoria: categoria ?? this.categoria,
      descricao: descricao ?? this.descricao,
      precoM2: precoM2 ?? this.precoM2,
      ativo: ativo ?? this.ativo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>($ServicosTable.$convertercategoria.toSql(categoria.value));
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (precoM2.present) {
      map['preco_m2'] = Variable<double>(precoM2.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServicosCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('categoria: $categoria, ')
          ..write('descricao: $descricao, ')
          ..write('precoM2: $precoM2, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }
}

class $OrcamentosTable extends Orcamentos with TableInfo<$OrcamentosTable, Orcamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrcamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta('clienteId');
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES clientes (id)'),
  );
  static const VerificationMeta _localMeta = const VerificationMeta('local');
  @override
  late final GeneratedColumn<String> local = GeneratedColumn<String>(
    'local',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta('criadoEm');
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _prazoConclusaoMeta = const VerificationMeta('prazoConclusao');
  @override
  late final GeneratedColumn<DateTime> prazoConclusao = GeneratedColumn<DateTime>(
    'prazo_conclusao',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prazoPagamentoMeta = const VerificationMeta('prazoPagamento');
  @override
  late final GeneratedColumn<String> prazoPagamento = GeneratedColumn<String>(
    'prazo_pagamento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<FormaPagamento, String> formaPagamento = GeneratedColumn<String>(
    'forma_pagamento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(FormaPagamento.pix.name),
  ).withConverter<FormaPagamento>($OrcamentosTable.$converterformaPagamento);
  static const VerificationMeta _parcelasMeta = const VerificationMeta('parcelas');
  @override
  late final GeneratedColumn<int> parcelas = GeneratedColumn<int>(
    'parcelas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _descontoMeta = const VerificationMeta('desconto');
  @override
  late final GeneratedColumn<double> desconto = GeneratedColumn<double>(
    'desconto',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _descontoPercentualMeta = const VerificationMeta('descontoPercentual');
  @override
  late final GeneratedColumn<bool> descontoPercentual = GeneratedColumn<bool>(
    'desconto_percentual',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("desconto_percentual" IN (0, 1))'),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<StatusOrcamento, String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(StatusOrcamento.enviado.name),
  ).withConverter<StatusOrcamento>($OrcamentosTable.$converterstatus);
  static const VerificationMeta _observacoesMeta = const VerificationMeta('observacoes');
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clienteId,
    local,
    criadoEm,
    prazoConclusao,
    prazoPagamento,
    formaPagamento,
    parcelas,
    desconto,
    descontoPercentual,
    status,
    observacoes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orcamentos';
  @override
  VerificationContext validateIntegrity(Insertable<Orcamento> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(_clienteIdMeta, clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta));
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('local')) {
      context.handle(_localMeta, local.isAcceptableOrUnknown(data['local']!, _localMeta));
    }
    if (data.containsKey('criado_em')) {
      context.handle(_criadoEmMeta, criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta));
    }
    if (data.containsKey('prazo_conclusao')) {
      context.handle(
        _prazoConclusaoMeta,
        prazoConclusao.isAcceptableOrUnknown(data['prazo_conclusao']!, _prazoConclusaoMeta),
      );
    }
    if (data.containsKey('prazo_pagamento')) {
      context.handle(
        _prazoPagamentoMeta,
        prazoPagamento.isAcceptableOrUnknown(data['prazo_pagamento']!, _prazoPagamentoMeta),
      );
    }
    if (data.containsKey('parcelas')) {
      context.handle(_parcelasMeta, parcelas.isAcceptableOrUnknown(data['parcelas']!, _parcelasMeta));
    }
    if (data.containsKey('desconto')) {
      context.handle(_descontoMeta, desconto.isAcceptableOrUnknown(data['desconto']!, _descontoMeta));
    }
    if (data.containsKey('desconto_percentual')) {
      context.handle(
        _descontoPercentualMeta,
        descontoPercentual.isAcceptableOrUnknown(data['desconto_percentual']!, _descontoPercentualMeta),
      );
    }
    if (data.containsKey('observacoes')) {
      context.handle(_observacoesMeta, observacoes.isAcceptableOrUnknown(data['observacoes']!, _observacoesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Orcamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Orcamento(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clienteId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}cliente_id'])!,
      local: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}local'])!,
      criadoEm: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}criado_em'])!,
      prazoConclusao: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}prazo_conclusao'],
      ),
      prazoPagamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prazo_pagamento'],
      )!,
      formaPagamento: $OrcamentosTable.$converterformaPagamento.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}forma_pagamento'])!,
      ),
      parcelas: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}parcelas'])!,
      desconto: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}desconto'])!,
      descontoPercentual: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}desconto_percentual'],
      )!,
      status: $OrcamentosTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      ),
      observacoes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}observacoes'])!,
    );
  }

  @override
  $OrcamentosTable createAlias(String alias) {
    return $OrcamentosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FormaPagamento, String, String> $converterformaPagamento =
      const EnumNameConverter<FormaPagamento>(FormaPagamento.values);
  static JsonTypeConverter2<StatusOrcamento, String, String> $converterstatus =
      const EnumNameConverter<StatusOrcamento>(StatusOrcamento.values);
}

class OrcamentosCompanion extends UpdateCompanion<Orcamento> {
  final Value<int> id;
  final Value<int> clienteId;
  final Value<String> local;
  final Value<DateTime> criadoEm;
  final Value<DateTime?> prazoConclusao;
  final Value<String> prazoPagamento;
  final Value<FormaPagamento> formaPagamento;
  final Value<int> parcelas;
  final Value<double> desconto;
  final Value<bool> descontoPercentual;
  final Value<StatusOrcamento> status;
  final Value<String> observacoes;
  const OrcamentosCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.local = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.prazoConclusao = const Value.absent(),
    this.prazoPagamento = const Value.absent(),
    this.formaPagamento = const Value.absent(),
    this.parcelas = const Value.absent(),
    this.desconto = const Value.absent(),
    this.descontoPercentual = const Value.absent(),
    this.status = const Value.absent(),
    this.observacoes = const Value.absent(),
  });
  OrcamentosCompanion.insert({
    this.id = const Value.absent(),
    required int clienteId,
    this.local = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.prazoConclusao = const Value.absent(),
    this.prazoPagamento = const Value.absent(),
    this.formaPagamento = const Value.absent(),
    this.parcelas = const Value.absent(),
    this.desconto = const Value.absent(),
    this.descontoPercentual = const Value.absent(),
    this.status = const Value.absent(),
    this.observacoes = const Value.absent(),
  }) : clienteId = Value(clienteId);
  static Insertable<Orcamento> custom({
    Expression<int>? id,
    Expression<int>? clienteId,
    Expression<String>? local,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? prazoConclusao,
    Expression<String>? prazoPagamento,
    Expression<String>? formaPagamento,
    Expression<int>? parcelas,
    Expression<double>? desconto,
    Expression<bool>? descontoPercentual,
    Expression<String>? status,
    Expression<String>? observacoes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (local != null) 'local': local,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (prazoConclusao != null) 'prazo_conclusao': prazoConclusao,
      if (prazoPagamento != null) 'prazo_pagamento': prazoPagamento,
      if (formaPagamento != null) 'forma_pagamento': formaPagamento,
      if (parcelas != null) 'parcelas': parcelas,
      if (desconto != null) 'desconto': desconto,
      if (descontoPercentual != null) 'desconto_percentual': descontoPercentual,
      if (status != null) 'status': status,
      if (observacoes != null) 'observacoes': observacoes,
    });
  }

  OrcamentosCompanion copyWith({
    Value<int>? id,
    Value<int>? clienteId,
    Value<String>? local,
    Value<DateTime>? criadoEm,
    Value<DateTime?>? prazoConclusao,
    Value<String>? prazoPagamento,
    Value<FormaPagamento>? formaPagamento,
    Value<int>? parcelas,
    Value<double>? desconto,
    Value<bool>? descontoPercentual,
    Value<StatusOrcamento>? status,
    Value<String>? observacoes,
  }) {
    return OrcamentosCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      local: local ?? this.local,
      criadoEm: criadoEm ?? this.criadoEm,
      prazoConclusao: prazoConclusao ?? this.prazoConclusao,
      prazoPagamento: prazoPagamento ?? this.prazoPagamento,
      formaPagamento: formaPagamento ?? this.formaPagamento,
      parcelas: parcelas ?? this.parcelas,
      desconto: desconto ?? this.desconto,
      descontoPercentual: descontoPercentual ?? this.descontoPercentual,
      status: status ?? this.status,
      observacoes: observacoes ?? this.observacoes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (local.present) {
      map['local'] = Variable<String>(local.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (prazoConclusao.present) {
      map['prazo_conclusao'] = Variable<DateTime>(prazoConclusao.value);
    }
    if (prazoPagamento.present) {
      map['prazo_pagamento'] = Variable<String>(prazoPagamento.value);
    }
    if (formaPagamento.present) {
      map['forma_pagamento'] = Variable<String>($OrcamentosTable.$converterformaPagamento.toSql(formaPagamento.value));
    }
    if (parcelas.present) {
      map['parcelas'] = Variable<int>(parcelas.value);
    }
    if (desconto.present) {
      map['desconto'] = Variable<double>(desconto.value);
    }
    if (descontoPercentual.present) {
      map['desconto_percentual'] = Variable<bool>(descontoPercentual.value);
    }
    if (status.present) {
      map['status'] = Variable<String>($OrcamentosTable.$converterstatus.toSql(status.value));
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrcamentosCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('local: $local, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('prazoConclusao: $prazoConclusao, ')
          ..write('prazoPagamento: $prazoPagamento, ')
          ..write('formaPagamento: $formaPagamento, ')
          ..write('parcelas: $parcelas, ')
          ..write('desconto: $desconto, ')
          ..write('descontoPercentual: $descontoPercentual, ')
          ..write('status: $status, ')
          ..write('observacoes: $observacoes')
          ..write(')'))
        .toString();
  }
}

class $ItensOrcamentoTable extends ItensOrcamento with TableInfo<$ItensOrcamentoTable, ItemOrcamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItensOrcamentoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _orcamentoIdMeta = const VerificationMeta('orcamentoId');
  @override
  late final GeneratedColumn<int> orcamentoId = GeneratedColumn<int>(
    'orcamento_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES orcamentos (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _servicoIdMeta = const VerificationMeta('servicoId');
  @override
  late final GeneratedColumn<int> servicoId = GeneratedColumn<int>(
    'servico_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES servicos (id) ON DELETE SET NULL'),
  );
  static const VerificationMeta _nomeServicoMeta = const VerificationMeta('nomeServico');
  @override
  late final GeneratedColumn<String> nomeServico = GeneratedColumn<String>(
    'nome_servico',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metragemMeta = const VerificationMeta('metragem');
  @override
  late final GeneratedColumn<double> metragem = GeneratedColumn<double>(
    'metragem',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precoM2Meta = const VerificationMeta('precoM2');
  @override
  late final GeneratedColumn<double> precoM2 = GeneratedColumn<double>(
    'preco_m2',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, orcamentoId, servicoId, nomeServico, metragem, precoM2];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'itens_orcamento';
  @override
  VerificationContext validateIntegrity(Insertable<ItemOrcamento> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('orcamento_id')) {
      context.handle(_orcamentoIdMeta, orcamentoId.isAcceptableOrUnknown(data['orcamento_id']!, _orcamentoIdMeta));
    } else if (isInserting) {
      context.missing(_orcamentoIdMeta);
    }
    if (data.containsKey('servico_id')) {
      context.handle(_servicoIdMeta, servicoId.isAcceptableOrUnknown(data['servico_id']!, _servicoIdMeta));
    }
    if (data.containsKey('nome_servico')) {
      context.handle(_nomeServicoMeta, nomeServico.isAcceptableOrUnknown(data['nome_servico']!, _nomeServicoMeta));
    } else if (isInserting) {
      context.missing(_nomeServicoMeta);
    }
    if (data.containsKey('metragem')) {
      context.handle(_metragemMeta, metragem.isAcceptableOrUnknown(data['metragem']!, _metragemMeta));
    } else if (isInserting) {
      context.missing(_metragemMeta);
    }
    if (data.containsKey('preco_m2')) {
      context.handle(_precoM2Meta, precoM2.isAcceptableOrUnknown(data['preco_m2']!, _precoM2Meta));
    } else if (isInserting) {
      context.missing(_precoM2Meta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemOrcamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemOrcamento(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      orcamentoId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}orcamento_id'])!,
      servicoId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}servico_id']),
      nomeServico: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome_servico'])!,
      metragem: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}metragem'])!,
      precoM2: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}preco_m2'])!,
    );
  }

  @override
  $ItensOrcamentoTable createAlias(String alias) {
    return $ItensOrcamentoTable(attachedDatabase, alias);
  }
}

class ItensOrcamentoCompanion extends UpdateCompanion<ItemOrcamento> {
  final Value<int> id;
  final Value<int> orcamentoId;
  final Value<int?> servicoId;
  final Value<String> nomeServico;
  final Value<double> metragem;
  final Value<double> precoM2;
  const ItensOrcamentoCompanion({
    this.id = const Value.absent(),
    this.orcamentoId = const Value.absent(),
    this.servicoId = const Value.absent(),
    this.nomeServico = const Value.absent(),
    this.metragem = const Value.absent(),
    this.precoM2 = const Value.absent(),
  });
  ItensOrcamentoCompanion.insert({
    this.id = const Value.absent(),
    required int orcamentoId,
    this.servicoId = const Value.absent(),
    required String nomeServico,
    required double metragem,
    required double precoM2,
  }) : orcamentoId = Value(orcamentoId),
       nomeServico = Value(nomeServico),
       metragem = Value(metragem),
       precoM2 = Value(precoM2);
  static Insertable<ItemOrcamento> custom({
    Expression<int>? id,
    Expression<int>? orcamentoId,
    Expression<int>? servicoId,
    Expression<String>? nomeServico,
    Expression<double>? metragem,
    Expression<double>? precoM2,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orcamentoId != null) 'orcamento_id': orcamentoId,
      if (servicoId != null) 'servico_id': servicoId,
      if (nomeServico != null) 'nome_servico': nomeServico,
      if (metragem != null) 'metragem': metragem,
      if (precoM2 != null) 'preco_m2': precoM2,
    });
  }

  ItensOrcamentoCompanion copyWith({
    Value<int>? id,
    Value<int>? orcamentoId,
    Value<int?>? servicoId,
    Value<String>? nomeServico,
    Value<double>? metragem,
    Value<double>? precoM2,
  }) {
    return ItensOrcamentoCompanion(
      id: id ?? this.id,
      orcamentoId: orcamentoId ?? this.orcamentoId,
      servicoId: servicoId ?? this.servicoId,
      nomeServico: nomeServico ?? this.nomeServico,
      metragem: metragem ?? this.metragem,
      precoM2: precoM2 ?? this.precoM2,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (orcamentoId.present) {
      map['orcamento_id'] = Variable<int>(orcamentoId.value);
    }
    if (servicoId.present) {
      map['servico_id'] = Variable<int>(servicoId.value);
    }
    if (nomeServico.present) {
      map['nome_servico'] = Variable<String>(nomeServico.value);
    }
    if (metragem.present) {
      map['metragem'] = Variable<double>(metragem.value);
    }
    if (precoM2.present) {
      map['preco_m2'] = Variable<double>(precoM2.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItensOrcamentoCompanion(')
          ..write('id: $id, ')
          ..write('orcamentoId: $orcamentoId, ')
          ..write('servicoId: $servicoId, ')
          ..write('nomeServico: $nomeServico, ')
          ..write('metragem: $metragem, ')
          ..write('precoM2: $precoM2')
          ..write(')'))
        .toString();
  }
}

class $PagamentosTable extends Pagamentos with TableInfo<$PagamentosTable, Pagamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PagamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _orcamentoIdMeta = const VerificationMeta('orcamentoId');
  @override
  late final GeneratedColumn<int> orcamentoId = GeneratedColumn<int>(
    'orcamento_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES orcamentos (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _numeroParcelaMeta = const VerificationMeta('numeroParcela');
  @override
  late final GeneratedColumn<int> numeroParcela = GeneratedColumn<int>(
    'numero_parcela',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vencimentoMeta = const VerificationMeta('vencimento');
  @override
  late final GeneratedColumn<DateTime> vencimento = GeneratedColumn<DateTime>(
    'vencimento',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FormaPagamento, String> forma = GeneratedColumn<String>(
    'forma',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(FormaPagamento.pix.name),
  ).withConverter<FormaPagamento>($PagamentosTable.$converterforma);
  static const VerificationMeta _recebidoEmMeta = const VerificationMeta('recebidoEm');
  @override
  late final GeneratedColumn<DateTime> recebidoEm = GeneratedColumn<DateTime>(
    'recebido_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, orcamentoId, numeroParcela, valor, vencimento, forma, recebidoEm];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pagamentos';
  @override
  VerificationContext validateIntegrity(Insertable<Pagamento> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('orcamento_id')) {
      context.handle(_orcamentoIdMeta, orcamentoId.isAcceptableOrUnknown(data['orcamento_id']!, _orcamentoIdMeta));
    } else if (isInserting) {
      context.missing(_orcamentoIdMeta);
    }
    if (data.containsKey('numero_parcela')) {
      context.handle(
        _numeroParcelaMeta,
        numeroParcela.isAcceptableOrUnknown(data['numero_parcela']!, _numeroParcelaMeta),
      );
    }
    if (data.containsKey('valor')) {
      context.handle(_valorMeta, valor.isAcceptableOrUnknown(data['valor']!, _valorMeta));
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('vencimento')) {
      context.handle(_vencimentoMeta, vencimento.isAcceptableOrUnknown(data['vencimento']!, _vencimentoMeta));
    } else if (isInserting) {
      context.missing(_vencimentoMeta);
    }
    if (data.containsKey('recebido_em')) {
      context.handle(_recebidoEmMeta, recebidoEm.isAcceptableOrUnknown(data['recebido_em']!, _recebidoEmMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pagamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pagamento(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      orcamentoId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}orcamento_id'])!,
      numeroParcela: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}numero_parcela'])!,
      valor: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}valor'])!,
      vencimento: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}vencimento'])!,
      forma: $PagamentosTable.$converterforma.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}forma'])!,
      ),
      recebidoEm: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}recebido_em']),
    );
  }

  @override
  $PagamentosTable createAlias(String alias) {
    return $PagamentosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FormaPagamento, String, String> $converterforma = const EnumNameConverter<FormaPagamento>(
    FormaPagamento.values,
  );
}

class PagamentosCompanion extends UpdateCompanion<Pagamento> {
  final Value<int> id;
  final Value<int> orcamentoId;
  final Value<int> numeroParcela;
  final Value<double> valor;
  final Value<DateTime> vencimento;
  final Value<FormaPagamento> forma;
  final Value<DateTime?> recebidoEm;
  const PagamentosCompanion({
    this.id = const Value.absent(),
    this.orcamentoId = const Value.absent(),
    this.numeroParcela = const Value.absent(),
    this.valor = const Value.absent(),
    this.vencimento = const Value.absent(),
    this.forma = const Value.absent(),
    this.recebidoEm = const Value.absent(),
  });
  PagamentosCompanion.insert({
    this.id = const Value.absent(),
    required int orcamentoId,
    this.numeroParcela = const Value.absent(),
    required double valor,
    required DateTime vencimento,
    this.forma = const Value.absent(),
    this.recebidoEm = const Value.absent(),
  }) : orcamentoId = Value(orcamentoId),
       valor = Value(valor),
       vencimento = Value(vencimento);
  static Insertable<Pagamento> custom({
    Expression<int>? id,
    Expression<int>? orcamentoId,
    Expression<int>? numeroParcela,
    Expression<double>? valor,
    Expression<DateTime>? vencimento,
    Expression<String>? forma,
    Expression<DateTime>? recebidoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orcamentoId != null) 'orcamento_id': orcamentoId,
      if (numeroParcela != null) 'numero_parcela': numeroParcela,
      if (valor != null) 'valor': valor,
      if (vencimento != null) 'vencimento': vencimento,
      if (forma != null) 'forma': forma,
      if (recebidoEm != null) 'recebido_em': recebidoEm,
    });
  }

  PagamentosCompanion copyWith({
    Value<int>? id,
    Value<int>? orcamentoId,
    Value<int>? numeroParcela,
    Value<double>? valor,
    Value<DateTime>? vencimento,
    Value<FormaPagamento>? forma,
    Value<DateTime?>? recebidoEm,
  }) {
    return PagamentosCompanion(
      id: id ?? this.id,
      orcamentoId: orcamentoId ?? this.orcamentoId,
      numeroParcela: numeroParcela ?? this.numeroParcela,
      valor: valor ?? this.valor,
      vencimento: vencimento ?? this.vencimento,
      forma: forma ?? this.forma,
      recebidoEm: recebidoEm ?? this.recebidoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (orcamentoId.present) {
      map['orcamento_id'] = Variable<int>(orcamentoId.value);
    }
    if (numeroParcela.present) {
      map['numero_parcela'] = Variable<int>(numeroParcela.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (vencimento.present) {
      map['vencimento'] = Variable<DateTime>(vencimento.value);
    }
    if (forma.present) {
      map['forma'] = Variable<String>($PagamentosTable.$converterforma.toSql(forma.value));
    }
    if (recebidoEm.present) {
      map['recebido_em'] = Variable<DateTime>(recebidoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PagamentosCompanion(')
          ..write('id: $id, ')
          ..write('orcamentoId: $orcamentoId, ')
          ..write('numeroParcela: $numeroParcela, ')
          ..write('valor: $valor, ')
          ..write('vencimento: $vencimento, ')
          ..write('forma: $forma, ')
          ..write('recebidoEm: $recebidoEm')
          ..write(')'))
        .toString();
  }
}

class $CustosTable extends Custos with TableInfo<$CustosTable, Custo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _orcamentoIdMeta = const VerificationMeta('orcamentoId');
  @override
  late final GeneratedColumn<int> orcamentoId = GeneratedColumn<int>(
    'orcamento_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES orcamentos (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoCusto, String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(TipoCusto.outros.name),
  ).withConverter<TipoCusto>($CustosTable.$convertertipo);
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<DateTime> data = GeneratedColumn<DateTime>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, orcamentoId, descricao, tipo, valor, data];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custos';
  @override
  VerificationContext validateIntegrity(Insertable<Custo> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('orcamento_id')) {
      context.handle(_orcamentoIdMeta, orcamentoId.isAcceptableOrUnknown(data['orcamento_id']!, _orcamentoIdMeta));
    } else if (isInserting) {
      context.missing(_orcamentoIdMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta, descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(_valorMeta, valor.isAcceptableOrUnknown(data['valor']!, _valorMeta));
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('data')) {
      context.handle(_dataMeta, this.data.isAcceptableOrUnknown(data['data']!, _dataMeta));
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Custo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Custo(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      orcamentoId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}orcamento_id'])!,
      descricao: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      tipo: $CustosTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}tipo'])!,
      ),
      valor: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}valor'])!,
      data: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}data'])!,
    );
  }

  @override
  $CustosTable createAlias(String alias) {
    return $CustosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoCusto, String, String> $convertertipo = const EnumNameConverter<TipoCusto>(
    TipoCusto.values,
  );
}

class CustosCompanion extends UpdateCompanion<Custo> {
  final Value<int> id;
  final Value<int> orcamentoId;
  final Value<String> descricao;
  final Value<TipoCusto> tipo;
  final Value<double> valor;
  final Value<DateTime> data;
  const CustosCompanion({
    this.id = const Value.absent(),
    this.orcamentoId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.tipo = const Value.absent(),
    this.valor = const Value.absent(),
    this.data = const Value.absent(),
  });
  CustosCompanion.insert({
    this.id = const Value.absent(),
    required int orcamentoId,
    required String descricao,
    this.tipo = const Value.absent(),
    required double valor,
    required DateTime data,
  }) : orcamentoId = Value(orcamentoId),
       descricao = Value(descricao),
       valor = Value(valor),
       data = Value(data);
  static Insertable<Custo> custom({
    Expression<int>? id,
    Expression<int>? orcamentoId,
    Expression<String>? descricao,
    Expression<String>? tipo,
    Expression<double>? valor,
    Expression<DateTime>? data,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orcamentoId != null) 'orcamento_id': orcamentoId,
      if (descricao != null) 'descricao': descricao,
      if (tipo != null) 'tipo': tipo,
      if (valor != null) 'valor': valor,
      if (data != null) 'data': data,
    });
  }

  CustosCompanion copyWith({
    Value<int>? id,
    Value<int>? orcamentoId,
    Value<String>? descricao,
    Value<TipoCusto>? tipo,
    Value<double>? valor,
    Value<DateTime>? data,
  }) {
    return CustosCompanion(
      id: id ?? this.id,
      orcamentoId: orcamentoId ?? this.orcamentoId,
      descricao: descricao ?? this.descricao,
      tipo: tipo ?? this.tipo,
      valor: valor ?? this.valor,
      data: data ?? this.data,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (orcamentoId.present) {
      map['orcamento_id'] = Variable<int>(orcamentoId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>($CustosTable.$convertertipo.toSql(tipo.value));
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (data.present) {
      map['data'] = Variable<DateTime>(data.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustosCompanion(')
          ..write('id: $id, ')
          ..write('orcamentoId: $orcamentoId, ')
          ..write('descricao: $descricao, ')
          ..write('tipo: $tipo, ')
          ..write('valor: $valor, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }
}

class $AgendamentosTable extends Agendamentos with TableInfo<$AgendamentosTable, Agendamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgendamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta('clienteId');
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES clientes (id) ON DELETE SET NULL'),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localMeta = const VerificationMeta('local');
  @override
  late final GeneratedColumn<String> local = GeneratedColumn<String>(
    'local',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _telefoneMeta = const VerificationMeta('telefone');
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dataHoraMeta = const VerificationMeta('dataHora');
  @override
  late final GeneratedColumn<DateTime> dataHora = GeneratedColumn<DateTime>(
    'data_hora',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoCompromisso, String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(TipoCompromisso.visitaOrcamento.name),
  ).withConverter<TipoCompromisso>($AgendamentosTable.$convertertipo);
  static const VerificationMeta _observacoesMeta = const VerificationMeta('observacoes');
  @override
  late final GeneratedColumn<String> observacoes = GeneratedColumn<String>(
    'observacoes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _concluidoMeta = const VerificationMeta('concluido');
  @override
  late final GeneratedColumn<bool> concluido = GeneratedColumn<bool>(
    'concluido',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("concluido" IN (0, 1))'),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, clienteId, nome, local, telefone, dataHora, tipo, observacoes, concluido];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agendamentos';
  @override
  VerificationContext validateIntegrity(Insertable<Agendamento> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cliente_id')) {
      context.handle(_clienteIdMeta, clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('local')) {
      context.handle(_localMeta, local.isAcceptableOrUnknown(data['local']!, _localMeta));
    }
    if (data.containsKey('telefone')) {
      context.handle(_telefoneMeta, telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta));
    }
    if (data.containsKey('data_hora')) {
      context.handle(_dataHoraMeta, dataHora.isAcceptableOrUnknown(data['data_hora']!, _dataHoraMeta));
    } else if (isInserting) {
      context.missing(_dataHoraMeta);
    }
    if (data.containsKey('observacoes')) {
      context.handle(_observacoesMeta, observacoes.isAcceptableOrUnknown(data['observacoes']!, _observacoesMeta));
    }
    if (data.containsKey('concluido')) {
      context.handle(_concluidoMeta, concluido.isAcceptableOrUnknown(data['concluido']!, _concluidoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Agendamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Agendamento(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clienteId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}cliente_id']),
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      local: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}local'])!,
      telefone: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}telefone'])!,
      dataHora: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}data_hora'])!,
      tipo: $AgendamentosTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}tipo'])!,
      ),
      observacoes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}observacoes'])!,
      concluido: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}concluido'])!,
    );
  }

  @override
  $AgendamentosTable createAlias(String alias) {
    return $AgendamentosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoCompromisso, String, String> $convertertipo = const EnumNameConverter<TipoCompromisso>(
    TipoCompromisso.values,
  );
}

class AgendamentosCompanion extends UpdateCompanion<Agendamento> {
  final Value<int> id;
  final Value<int?> clienteId;
  final Value<String> nome;
  final Value<String> local;
  final Value<String> telefone;
  final Value<DateTime> dataHora;
  final Value<TipoCompromisso> tipo;
  final Value<String> observacoes;
  final Value<bool> concluido;
  const AgendamentosCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.nome = const Value.absent(),
    this.local = const Value.absent(),
    this.telefone = const Value.absent(),
    this.dataHora = const Value.absent(),
    this.tipo = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.concluido = const Value.absent(),
  });
  AgendamentosCompanion.insert({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    required String nome,
    this.local = const Value.absent(),
    this.telefone = const Value.absent(),
    required DateTime dataHora,
    this.tipo = const Value.absent(),
    this.observacoes = const Value.absent(),
    this.concluido = const Value.absent(),
  }) : nome = Value(nome),
       dataHora = Value(dataHora);
  static Insertable<Agendamento> custom({
    Expression<int>? id,
    Expression<int>? clienteId,
    Expression<String>? nome,
    Expression<String>? local,
    Expression<String>? telefone,
    Expression<DateTime>? dataHora,
    Expression<String>? tipo,
    Expression<String>? observacoes,
    Expression<bool>? concluido,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (nome != null) 'nome': nome,
      if (local != null) 'local': local,
      if (telefone != null) 'telefone': telefone,
      if (dataHora != null) 'data_hora': dataHora,
      if (tipo != null) 'tipo': tipo,
      if (observacoes != null) 'observacoes': observacoes,
      if (concluido != null) 'concluido': concluido,
    });
  }

  AgendamentosCompanion copyWith({
    Value<int>? id,
    Value<int?>? clienteId,
    Value<String>? nome,
    Value<String>? local,
    Value<String>? telefone,
    Value<DateTime>? dataHora,
    Value<TipoCompromisso>? tipo,
    Value<String>? observacoes,
    Value<bool>? concluido,
  }) {
    return AgendamentosCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      nome: nome ?? this.nome,
      local: local ?? this.local,
      telefone: telefone ?? this.telefone,
      dataHora: dataHora ?? this.dataHora,
      tipo: tipo ?? this.tipo,
      observacoes: observacoes ?? this.observacoes,
      concluido: concluido ?? this.concluido,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (local.present) {
      map['local'] = Variable<String>(local.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (dataHora.present) {
      map['data_hora'] = Variable<DateTime>(dataHora.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>($AgendamentosTable.$convertertipo.toSql(tipo.value));
    }
    if (observacoes.present) {
      map['observacoes'] = Variable<String>(observacoes.value);
    }
    if (concluido.present) {
      map['concluido'] = Variable<bool>(concluido.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentosCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('nome: $nome, ')
          ..write('local: $local, ')
          ..write('telefone: $telefone, ')
          ..write('dataHora: $dataHora, ')
          ..write('tipo: $tipo, ')
          ..write('observacoes: $observacoes, ')
          ..write('concluido: $concluido')
          ..write(')'))
        .toString();
  }
}

class $ConfiguracoesTable extends Configuracoes with TableInfo<$ConfiguracoesTable, Prestador> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConfiguracoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _nomePrestadorMeta = const VerificationMeta('nomePrestador');
  @override
  late final GeneratedColumn<String> nomePrestador = GeneratedColumn<String>(
    'nome_prestador',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _documentoMeta = const VerificationMeta('documento');
  @override
  late final GeneratedColumn<String> documento = GeneratedColumn<String>(
    'documento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _telefoneMeta = const VerificationMeta('telefone');
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _logoMeta = const VerificationMeta('logo');
  @override
  late final GeneratedColumn<Uint8List> logo = GeneratedColumn<Uint8List>(
    'logo',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assinaturaMeta = const VerificationMeta('assinatura');
  @override
  late final GeneratedColumn<Uint8List> assinatura = GeneratedColumn<Uint8List>(
    'assinatura',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nomePrestador, documento, telefone, email, logo, assinatura];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'configuracoes';
  @override
  VerificationContext validateIntegrity(Insertable<Prestador> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome_prestador')) {
      context.handle(
        _nomePrestadorMeta,
        nomePrestador.isAcceptableOrUnknown(data['nome_prestador']!, _nomePrestadorMeta),
      );
    }
    if (data.containsKey('documento')) {
      context.handle(_documentoMeta, documento.isAcceptableOrUnknown(data['documento']!, _documentoMeta));
    }
    if (data.containsKey('telefone')) {
      context.handle(_telefoneMeta, telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta));
    }
    if (data.containsKey('email')) {
      context.handle(_emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('logo')) {
      context.handle(_logoMeta, logo.isAcceptableOrUnknown(data['logo']!, _logoMeta));
    }
    if (data.containsKey('assinatura')) {
      context.handle(_assinaturaMeta, assinatura.isAcceptableOrUnknown(data['assinatura']!, _assinaturaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prestador map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prestador(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nomePrestador: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome_prestador'])!,
      documento: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}documento'])!,
      telefone: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}telefone'])!,
      email: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      logo: attachedDatabase.typeMapping.read(DriftSqlType.blob, data['${effectivePrefix}logo']),
      assinatura: attachedDatabase.typeMapping.read(DriftSqlType.blob, data['${effectivePrefix}assinatura']),
    );
  }

  @override
  $ConfiguracoesTable createAlias(String alias) {
    return $ConfiguracoesTable(attachedDatabase, alias);
  }
}

class ConfiguracoesCompanion extends UpdateCompanion<Prestador> {
  final Value<int> id;
  final Value<String> nomePrestador;
  final Value<String> documento;
  final Value<String> telefone;
  final Value<String> email;
  final Value<Uint8List?> logo;
  final Value<Uint8List?> assinatura;
  const ConfiguracoesCompanion({
    this.id = const Value.absent(),
    this.nomePrestador = const Value.absent(),
    this.documento = const Value.absent(),
    this.telefone = const Value.absent(),
    this.email = const Value.absent(),
    this.logo = const Value.absent(),
    this.assinatura = const Value.absent(),
  });
  ConfiguracoesCompanion.insert({
    this.id = const Value.absent(),
    this.nomePrestador = const Value.absent(),
    this.documento = const Value.absent(),
    this.telefone = const Value.absent(),
    this.email = const Value.absent(),
    this.logo = const Value.absent(),
    this.assinatura = const Value.absent(),
  });
  static Insertable<Prestador> custom({
    Expression<int>? id,
    Expression<String>? nomePrestador,
    Expression<String>? documento,
    Expression<String>? telefone,
    Expression<String>? email,
    Expression<Uint8List>? logo,
    Expression<Uint8List>? assinatura,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nomePrestador != null) 'nome_prestador': nomePrestador,
      if (documento != null) 'documento': documento,
      if (telefone != null) 'telefone': telefone,
      if (email != null) 'email': email,
      if (logo != null) 'logo': logo,
      if (assinatura != null) 'assinatura': assinatura,
    });
  }

  ConfiguracoesCompanion copyWith({
    Value<int>? id,
    Value<String>? nomePrestador,
    Value<String>? documento,
    Value<String>? telefone,
    Value<String>? email,
    Value<Uint8List?>? logo,
    Value<Uint8List?>? assinatura,
  }) {
    return ConfiguracoesCompanion(
      id: id ?? this.id,
      nomePrestador: nomePrestador ?? this.nomePrestador,
      documento: documento ?? this.documento,
      telefone: telefone ?? this.telefone,
      email: email ?? this.email,
      logo: logo ?? this.logo,
      assinatura: assinatura ?? this.assinatura,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nomePrestador.present) {
      map['nome_prestador'] = Variable<String>(nomePrestador.value);
    }
    if (documento.present) {
      map['documento'] = Variable<String>(documento.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (logo.present) {
      map['logo'] = Variable<Uint8List>(logo.value);
    }
    if (assinatura.present) {
      map['assinatura'] = Variable<Uint8List>(assinatura.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracoesCompanion(')
          ..write('id: $id, ')
          ..write('nomePrestador: $nomePrestador, ')
          ..write('documento: $documento, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('logo: $logo, ')
          ..write('assinatura: $assinatura')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClientesTable clientes = $ClientesTable(this);
  late final $ServicosTable servicos = $ServicosTable(this);
  late final $OrcamentosTable orcamentos = $OrcamentosTable(this);
  late final $ItensOrcamentoTable itensOrcamento = $ItensOrcamentoTable(this);
  late final $PagamentosTable pagamentos = $PagamentosTable(this);
  late final $CustosTable custos = $CustosTable(this);
  late final $AgendamentosTable agendamentos = $AgendamentosTable(this);
  late final $ConfiguracoesTable configuracoes = $ConfiguracoesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    clientes,
    servicos,
    orcamentos,
    itensOrcamento,
    pagamentos,
    custos,
    agendamentos,
    configuracoes,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName('orcamentos', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('itens_orcamento', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('servicos', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('itens_orcamento', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('orcamentos', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('pagamentos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('orcamentos', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('custos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('clientes', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('agendamentos', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$ClientesTableCreateCompanionBuilder = ClientesCompanion Function({
  Value<int> id,
  required String nome,
  Value<TipoCliente> tipo,
  Value<String> telefone,
  Value<String> endereco,
  Value<String> observacoes,
  Value<DateTime> criadoEm,
});
typedef $$ClientesTableUpdateCompanionBuilder = ClientesCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<TipoCliente> tipo,
  Value<String> telefone,
  Value<String> endereco,
  Value<String> observacoes,
  Value<DateTime> criadoEm,
});

final class $$ClientesTableReferences extends BaseReferences<_$AppDatabase, $ClientesTable, Cliente> {
  $$ClientesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrcamentosTable, List<Orcamento>> _orcamentosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.orcamentos, aliasName: 'clientes__id__orcamentos__cliente_id');

  $$OrcamentosTableProcessedTableManager get orcamentosRefs {
    final manager = $$OrcamentosTableTableManager(
      $_db,
      $_db.orcamentos,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_orcamentosRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AgendamentosTable, List<Agendamento>> _agendamentosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.agendamentos, aliasName: 'clientes__id__agendamentos__cliente_id');

  $$AgendamentosTableProcessedTableManager get agendamentosRefs {
    final manager = $$AgendamentosTableTableManager(
      $_db,
      $_db.agendamentos,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_agendamentosRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ClientesTableFilterComposer extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoCliente, TipoCliente, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => ColumnFilters(column));

  Expression<bool> orcamentosRefs(Expression<bool> Function($$OrcamentosTableFilterComposer f) f) {
    final $$OrcamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.clienteId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableFilterComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> agendamentosRefs(Expression<bool> Function($$AgendamentosTableFilterComposer f) f) {
    final $$AgendamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.clienteId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$AgendamentosTableFilterComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableOrderingComposer extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endereco =>
      $composableBuilder(column: $table.endereco, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => ColumnOrderings(column));
}

class $$ClientesTableAnnotationComposer extends Composer<_$AppDatabase, $ClientesTable> {
  $$ClientesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoCliente, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get telefone => $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get endereco => $composableBuilder(column: $table.endereco, builder: (column) => column);

  GeneratedColumn<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm => $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  Expression<T> orcamentosRefs<T extends Object>(Expression<T> Function($$OrcamentosTableAnnotationComposer a) f) {
    final $$OrcamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.clienteId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> agendamentosRefs<T extends Object>(Expression<T> Function($$AgendamentosTableAnnotationComposer a) f) {
    final $$AgendamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.agendamentos,
      getReferencedColumn: (t) => t.clienteId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$AgendamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.agendamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientesTable,
          Cliente,
          $$ClientesTableFilterComposer,
          $$ClientesTableOrderingComposer,
          $$ClientesTableAnnotationComposer,
          $$ClientesTableCreateCompanionBuilder,
          $$ClientesTableUpdateCompanionBuilder,
          (Cliente, $$ClientesTableReferences),
          Cliente,
          PrefetchHooks Function({bool orcamentosRefs, bool agendamentosRefs})
        > {
  $$ClientesTableTableManager(_$AppDatabase db, $ClientesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ClientesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ClientesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ClientesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<TipoCliente> tipo = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                Value<String> endereco = const Value.absent(),
                Value<String> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ClientesCompanion(
                id: id,
                nome: nome,
                tipo: tipo,
                telefone: telefone,
                endereco: endereco,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                Value<TipoCliente> tipo = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                Value<String> endereco = const Value.absent(),
                Value<String> observacoes = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
              }) => ClientesCompanion.insert(
                id: id,
                nome: nome,
                tipo: tipo,
                telefone: telefone,
                endereco: endereco,
                observacoes: observacoes,
                criadoEm: criadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$ClientesTable, Cliente>(table), $$ClientesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({orcamentosRefs = false, agendamentosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (orcamentosRefs) db.orcamentos, if (agendamentosRefs) db.agendamentos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (orcamentosRefs)
                    await $_getPrefetchedDataByColumns<Cliente, $ClientesTable, Orcamento, $OrcamentosTable>(
                      currentTable: table,
                      referencedTable: $$ClientesTableReferences._orcamentosRefsTable(db),
                      managerFromTypedResult: (p0) => $$ClientesTableReferences(db, table, p0).orcamentosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'cliente_id',
                      typedResults: items,
                    ),
                  if (agendamentosRefs)
                    await $_getPrefetchedDataByColumns<Cliente, $ClientesTable, Agendamento, $AgendamentosTable>(
                      currentTable: table,
                      referencedTable: $$ClientesTableReferences._agendamentosRefsTable(db),
                      managerFromTypedResult: (p0) => $$ClientesTableReferences(db, table, p0).agendamentosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'cliente_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ClientesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientesTable,
      Cliente,
      $$ClientesTableFilterComposer,
      $$ClientesTableOrderingComposer,
      $$ClientesTableAnnotationComposer,
      $$ClientesTableCreateCompanionBuilder,
      $$ClientesTableUpdateCompanionBuilder,
      (Cliente, $$ClientesTableReferences),
      Cliente,
      PrefetchHooks Function({bool orcamentosRefs, bool agendamentosRefs})
    >;
typedef $$ServicosTableCreateCompanionBuilder = ServicosCompanion Function({
  Value<int> id,
  required String nome,
  required CategoriaServico categoria,
  Value<String> descricao,
  Value<double> precoM2,
  Value<bool> ativo,
});
typedef $$ServicosTableUpdateCompanionBuilder = ServicosCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<CategoriaServico> categoria,
  Value<String> descricao,
  Value<double> precoM2,
  Value<bool> ativo,
});

final class $$ServicosTableReferences extends BaseReferences<_$AppDatabase, $ServicosTable, Servico> {
  $$ServicosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ItensOrcamentoTable, List<ItemOrcamento>> _itensOrcamentoRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.itensOrcamento, aliasName: 'servicos__id__itens_orcamento__servico_id');

  $$ItensOrcamentoTableProcessedTableManager get itensOrcamentoRefs {
    final manager = $$ItensOrcamentoTableTableManager(
      $_db,
      $_db.itensOrcamento,
    ).filter((f) => f.servicoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_itensOrcamentoRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ServicosTableFilterComposer extends Composer<_$AppDatabase, $ServicosTable> {
  $$ServicosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<CategoriaServico, CategoriaServico, String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get precoM2 =>
      $composableBuilder(column: $table.precoM2, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ativo => $composableBuilder(column: $table.ativo, builder: (column) => ColumnFilters(column));

  Expression<bool> itensOrcamentoRefs(Expression<bool> Function($$ItensOrcamentoTableFilterComposer f) f) {
    final $$ItensOrcamentoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensOrcamento,
      getReferencedColumn: (t) => t.servicoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItensOrcamentoTableFilterComposer(
            $db: $db,
            $table: $db.itensOrcamento,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServicosTableOrderingComposer extends Composer<_$AppDatabase, $ServicosTable> {
  $$ServicosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get precoM2 =>
      $composableBuilder(column: $table.precoM2, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => ColumnOrderings(column));
}

class $$ServicosTableAnnotationComposer extends Composer<_$AppDatabase, $ServicosTable> {
  $$ServicosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CategoriaServico, String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<String> get descricao => $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<double> get precoM2 => $composableBuilder(column: $table.precoM2, builder: (column) => column);

  GeneratedColumn<bool> get ativo => $composableBuilder(column: $table.ativo, builder: (column) => column);

  Expression<T> itensOrcamentoRefs<T extends Object>(
    Expression<T> Function($$ItensOrcamentoTableAnnotationComposer a) f,
  ) {
    final $$ItensOrcamentoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensOrcamento,
      getReferencedColumn: (t) => t.servicoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItensOrcamentoTableAnnotationComposer(
            $db: $db,
            $table: $db.itensOrcamento,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServicosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServicosTable,
          Servico,
          $$ServicosTableFilterComposer,
          $$ServicosTableOrderingComposer,
          $$ServicosTableAnnotationComposer,
          $$ServicosTableCreateCompanionBuilder,
          $$ServicosTableUpdateCompanionBuilder,
          (Servico, $$ServicosTableReferences),
          Servico,
          PrefetchHooks Function({bool itensOrcamentoRefs})
        > {
  $$ServicosTableTableManager(_$AppDatabase db, $ServicosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ServicosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ServicosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ServicosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<CategoriaServico> categoria = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<double> precoM2 = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
              }) => ServicosCompanion(
                id: id,
                nome: nome,
                categoria: categoria,
                descricao: descricao,
                precoM2: precoM2,
                ativo: ativo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nome,
                required CategoriaServico categoria,
                Value<String> descricao = const Value.absent(),
                Value<double> precoM2 = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
              }) => ServicosCompanion.insert(
                id: id,
                nome: nome,
                categoria: categoria,
                descricao: descricao,
                precoM2: precoM2,
                ativo: ativo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$ServicosTable, Servico>(table), $$ServicosTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({itensOrcamentoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (itensOrcamentoRefs) db.itensOrcamento],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (itensOrcamentoRefs)
                    await $_getPrefetchedDataByColumns<Servico, $ServicosTable, ItemOrcamento, $ItensOrcamentoTable>(
                      currentTable: table,
                      referencedTable: $$ServicosTableReferences._itensOrcamentoRefsTable(db),
                      managerFromTypedResult: (p0) => $$ServicosTableReferences(db, table, p0).itensOrcamentoRefs,
                      currentColumn: 'id',
                      referencedColumn: 'servico_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ServicosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServicosTable,
      Servico,
      $$ServicosTableFilterComposer,
      $$ServicosTableOrderingComposer,
      $$ServicosTableAnnotationComposer,
      $$ServicosTableCreateCompanionBuilder,
      $$ServicosTableUpdateCompanionBuilder,
      (Servico, $$ServicosTableReferences),
      Servico,
      PrefetchHooks Function({bool itensOrcamentoRefs})
    >;
typedef $$OrcamentosTableCreateCompanionBuilder = OrcamentosCompanion Function({
  Value<int> id,
  required int clienteId,
  Value<String> local,
  Value<DateTime> criadoEm,
  Value<DateTime?> prazoConclusao,
  Value<String> prazoPagamento,
  Value<FormaPagamento> formaPagamento,
  Value<int> parcelas,
  Value<double> desconto,
  Value<bool> descontoPercentual,
  Value<StatusOrcamento> status,
  Value<String> observacoes,
});
typedef $$OrcamentosTableUpdateCompanionBuilder = OrcamentosCompanion Function({
  Value<int> id,
  Value<int> clienteId,
  Value<String> local,
  Value<DateTime> criadoEm,
  Value<DateTime?> prazoConclusao,
  Value<String> prazoPagamento,
  Value<FormaPagamento> formaPagamento,
  Value<int> parcelas,
  Value<double> desconto,
  Value<bool> descontoPercentual,
  Value<StatusOrcamento> status,
  Value<String> observacoes,
});

final class $$OrcamentosTableReferences extends BaseReferences<_$AppDatabase, $OrcamentosTable, Orcamento> {
  $$OrcamentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientesTable _clienteIdTable(_$AppDatabase db) =>
      db.clientes.createAlias('orcamentos__cliente_id__clientes__id');

  $$ClientesTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<int>('cliente_id')!;

    final manager = $$ClientesTableTableManager($_db, $_db.clientes).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ItensOrcamentoTable, List<ItemOrcamento>> _itensOrcamentoRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.itensOrcamento, aliasName: 'orcamentos__id__itens_orcamento__orcamento_id');

  $$ItensOrcamentoTableProcessedTableManager get itensOrcamentoRefs {
    final manager = $$ItensOrcamentoTableTableManager(
      $_db,
      $_db.itensOrcamento,
    ).filter((f) => f.orcamentoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_itensOrcamentoRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PagamentosTable, List<Pagamento>> _pagamentosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.pagamentos, aliasName: 'orcamentos__id__pagamentos__orcamento_id');

  $$PagamentosTableProcessedTableManager get pagamentosRefs {
    final manager = $$PagamentosTableTableManager(
      $_db,
      $_db.pagamentos,
    ).filter((f) => f.orcamentoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pagamentosRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CustosTable, List<Custo>> _custosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.custos, aliasName: 'orcamentos__id__custos__orcamento_id');

  $$CustosTableProcessedTableManager get custosRefs {
    final manager = $$CustosTableTableManager(
      $_db,
      $_db.custos,
    ).filter((f) => f.orcamentoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_custosRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$OrcamentosTableFilterComposer extends Composer<_$AppDatabase, $OrcamentosTable> {
  $$OrcamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get local =>
      $composableBuilder(column: $table.local, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get prazoConclusao =>
      $composableBuilder(column: $table.prazoConclusao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prazoPagamento =>
      $composableBuilder(column: $table.prazoPagamento, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<FormaPagamento, FormaPagamento, String> get formaPagamento =>
      $composableBuilder(column: $table.formaPagamento, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get parcelas =>
      $composableBuilder(column: $table.parcelas, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get desconto =>
      $composableBuilder(column: $table.desconto, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get descontoPercentual =>
      $composableBuilder(column: $table.descontoPercentual, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<StatusOrcamento, StatusOrcamento, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => ColumnFilters(column));

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> itensOrcamentoRefs(Expression<bool> Function($$ItensOrcamentoTableFilterComposer f) f) {
    final $$ItensOrcamentoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensOrcamento,
      getReferencedColumn: (t) => t.orcamentoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItensOrcamentoTableFilterComposer(
            $db: $db,
            $table: $db.itensOrcamento,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pagamentosRefs(Expression<bool> Function($$PagamentosTableFilterComposer f) f) {
    final $$PagamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.orcamentoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PagamentosTableFilterComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> custosRefs(Expression<bool> Function($$CustosTableFilterComposer f) f) {
    final $$CustosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.custos,
      getReferencedColumn: (t) => t.orcamentoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CustosTableFilterComposer(
            $db: $db,
            $table: $db.custos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrcamentosTableOrderingComposer extends Composer<_$AppDatabase, $OrcamentosTable> {
  $$OrcamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get local =>
      $composableBuilder(column: $table.local, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get prazoConclusao =>
      $composableBuilder(column: $table.prazoConclusao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prazoPagamento =>
      $composableBuilder(column: $table.prazoPagamento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get formaPagamento =>
      $composableBuilder(column: $table.formaPagamento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get parcelas =>
      $composableBuilder(column: $table.parcelas, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get desconto =>
      $composableBuilder(column: $table.desconto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get descontoPercentual =>
      $composableBuilder(column: $table.descontoPercentual, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => ColumnOrderings(column));

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrcamentosTableAnnotationComposer extends Composer<_$AppDatabase, $OrcamentosTable> {
  $$OrcamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get local => $composableBuilder(column: $table.local, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm => $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get prazoConclusao =>
      $composableBuilder(column: $table.prazoConclusao, builder: (column) => column);

  GeneratedColumn<String> get prazoPagamento =>
      $composableBuilder(column: $table.prazoPagamento, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FormaPagamento, String> get formaPagamento =>
      $composableBuilder(column: $table.formaPagamento, builder: (column) => column);

  GeneratedColumn<int> get parcelas => $composableBuilder(column: $table.parcelas, builder: (column) => column);

  GeneratedColumn<double> get desconto => $composableBuilder(column: $table.desconto, builder: (column) => column);

  GeneratedColumn<bool> get descontoPercentual =>
      $composableBuilder(column: $table.descontoPercentual, builder: (column) => column);

  GeneratedColumnWithTypeConverter<StatusOrcamento, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => column);

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> itensOrcamentoRefs<T extends Object>(
    Expression<T> Function($$ItensOrcamentoTableAnnotationComposer a) f,
  ) {
    final $$ItensOrcamentoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensOrcamento,
      getReferencedColumn: (t) => t.orcamentoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItensOrcamentoTableAnnotationComposer(
            $db: $db,
            $table: $db.itensOrcamento,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pagamentosRefs<T extends Object>(Expression<T> Function($$PagamentosTableAnnotationComposer a) f) {
    final $$PagamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pagamentos,
      getReferencedColumn: (t) => t.orcamentoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PagamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.pagamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> custosRefs<T extends Object>(Expression<T> Function($$CustosTableAnnotationComposer a) f) {
    final $$CustosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.custos,
      getReferencedColumn: (t) => t.orcamentoId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CustosTableAnnotationComposer(
            $db: $db,
            $table: $db.custos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrcamentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrcamentosTable,
          Orcamento,
          $$OrcamentosTableFilterComposer,
          $$OrcamentosTableOrderingComposer,
          $$OrcamentosTableAnnotationComposer,
          $$OrcamentosTableCreateCompanionBuilder,
          $$OrcamentosTableUpdateCompanionBuilder,
          (Orcamento, $$OrcamentosTableReferences),
          Orcamento,
          PrefetchHooks Function({bool clienteId, bool itensOrcamentoRefs, bool pagamentosRefs, bool custosRefs})
        > {
  $$OrcamentosTableTableManager(_$AppDatabase db, $OrcamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$OrcamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$OrcamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$OrcamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> clienteId = const Value.absent(),
                Value<String> local = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime?> prazoConclusao = const Value.absent(),
                Value<String> prazoPagamento = const Value.absent(),
                Value<FormaPagamento> formaPagamento = const Value.absent(),
                Value<int> parcelas = const Value.absent(),
                Value<double> desconto = const Value.absent(),
                Value<bool> descontoPercentual = const Value.absent(),
                Value<StatusOrcamento> status = const Value.absent(),
                Value<String> observacoes = const Value.absent(),
              }) => OrcamentosCompanion(
                id: id,
                clienteId: clienteId,
                local: local,
                criadoEm: criadoEm,
                prazoConclusao: prazoConclusao,
                prazoPagamento: prazoPagamento,
                formaPagamento: formaPagamento,
                parcelas: parcelas,
                desconto: desconto,
                descontoPercentual: descontoPercentual,
                status: status,
                observacoes: observacoes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int clienteId,
                Value<String> local = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime?> prazoConclusao = const Value.absent(),
                Value<String> prazoPagamento = const Value.absent(),
                Value<FormaPagamento> formaPagamento = const Value.absent(),
                Value<int> parcelas = const Value.absent(),
                Value<double> desconto = const Value.absent(),
                Value<bool> descontoPercentual = const Value.absent(),
                Value<StatusOrcamento> status = const Value.absent(),
                Value<String> observacoes = const Value.absent(),
              }) => OrcamentosCompanion.insert(
                id: id,
                clienteId: clienteId,
                local: local,
                criadoEm: criadoEm,
                prazoConclusao: prazoConclusao,
                prazoPagamento: prazoPagamento,
                formaPagamento: formaPagamento,
                parcelas: parcelas,
                desconto: desconto,
                descontoPercentual: descontoPercentual,
                status: status,
                observacoes: observacoes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$OrcamentosTable, Orcamento>(table), $$OrcamentosTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback:
              ({clienteId = false, itensOrcamentoRefs = false, pagamentosRefs = false, custosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (itensOrcamentoRefs) db.itensOrcamento,
                    if (pagamentosRefs) db.pagamentos,
                    if (custosRefs) db.custos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (clienteId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.clienteId,
                            referencedTable: $$OrcamentosTableReferences._clienteIdTable(db),
                            referencedColumn: $$OrcamentosTableReferences._clienteIdTable(db).id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (itensOrcamentoRefs)
                        await $_getPrefetchedDataByColumns<
                          Orcamento,
                          $OrcamentosTable,
                          ItemOrcamento,
                          $ItensOrcamentoTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrcamentosTableReferences._itensOrcamentoRefsTable(db),
                          managerFromTypedResult: (p0) => $$OrcamentosTableReferences(db, table, p0).itensOrcamentoRefs,
                          currentColumn: 'id',
                          referencedColumn: 'orcamento_id',
                          typedResults: items,
                        ),
                      if (pagamentosRefs)
                        await $_getPrefetchedDataByColumns<Orcamento, $OrcamentosTable, Pagamento, $PagamentosTable>(
                          currentTable: table,
                          referencedTable: $$OrcamentosTableReferences._pagamentosRefsTable(db),
                          managerFromTypedResult: (p0) => $$OrcamentosTableReferences(db, table, p0).pagamentosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'orcamento_id',
                          typedResults: items,
                        ),
                      if (custosRefs)
                        await $_getPrefetchedDataByColumns<Orcamento, $OrcamentosTable, Custo, $CustosTable>(
                          currentTable: table,
                          referencedTable: $$OrcamentosTableReferences._custosRefsTable(db),
                          managerFromTypedResult: (p0) => $$OrcamentosTableReferences(db, table, p0).custosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'orcamento_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrcamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrcamentosTable,
      Orcamento,
      $$OrcamentosTableFilterComposer,
      $$OrcamentosTableOrderingComposer,
      $$OrcamentosTableAnnotationComposer,
      $$OrcamentosTableCreateCompanionBuilder,
      $$OrcamentosTableUpdateCompanionBuilder,
      (Orcamento, $$OrcamentosTableReferences),
      Orcamento,
      PrefetchHooks Function({bool clienteId, bool itensOrcamentoRefs, bool pagamentosRefs, bool custosRefs})
    >;
typedef $$ItensOrcamentoTableCreateCompanionBuilder = ItensOrcamentoCompanion Function({
  Value<int> id,
  required int orcamentoId,
  Value<int?> servicoId,
  required String nomeServico,
  required double metragem,
  required double precoM2,
});
typedef $$ItensOrcamentoTableUpdateCompanionBuilder = ItensOrcamentoCompanion Function({
  Value<int> id,
  Value<int> orcamentoId,
  Value<int?> servicoId,
  Value<String> nomeServico,
  Value<double> metragem,
  Value<double> precoM2,
});

final class $$ItensOrcamentoTableReferences extends BaseReferences<_$AppDatabase, $ItensOrcamentoTable, ItemOrcamento> {
  $$ItensOrcamentoTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrcamentosTable _orcamentoIdTable(_$AppDatabase db) =>
      db.orcamentos.createAlias('itens_orcamento__orcamento_id__orcamentos__id');

  $$OrcamentosTableProcessedTableManager get orcamentoId {
    final $_column = $_itemColumn<int>('orcamento_id')!;

    final manager = $$OrcamentosTableTableManager($_db, $_db.orcamentos).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orcamentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ServicosTable _servicoIdTable(_$AppDatabase db) =>
      db.servicos.createAlias('itens_orcamento__servico_id__servicos__id');

  $$ServicosTableProcessedTableManager? get servicoId {
    final $_column = $_itemColumn<int>('servico_id');
    if ($_column == null) return null;
    final manager = $$ServicosTableTableManager($_db, $_db.servicos).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_servicoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ItensOrcamentoTableFilterComposer extends Composer<_$AppDatabase, $ItensOrcamentoTable> {
  $$ItensOrcamentoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomeServico =>
      $composableBuilder(column: $table.nomeServico, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get metragem =>
      $composableBuilder(column: $table.metragem, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get precoM2 =>
      $composableBuilder(column: $table.precoM2, builder: (column) => ColumnFilters(column));

  $$OrcamentosTableFilterComposer get orcamentoId {
    final $$OrcamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableFilterComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicosTableFilterComposer get servicoId {
    final $$ServicosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicoId,
      referencedTable: $db.servicos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ServicosTableFilterComposer(
            $db: $db,
            $table: $db.servicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensOrcamentoTableOrderingComposer extends Composer<_$AppDatabase, $ItensOrcamentoTable> {
  $$ItensOrcamentoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomeServico =>
      $composableBuilder(column: $table.nomeServico, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get metragem =>
      $composableBuilder(column: $table.metragem, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get precoM2 =>
      $composableBuilder(column: $table.precoM2, builder: (column) => ColumnOrderings(column));

  $$OrcamentosTableOrderingComposer get orcamentoId {
    final $$OrcamentosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableOrderingComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicosTableOrderingComposer get servicoId {
    final $$ServicosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicoId,
      referencedTable: $db.servicos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ServicosTableOrderingComposer(
            $db: $db,
            $table: $db.servicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensOrcamentoTableAnnotationComposer extends Composer<_$AppDatabase, $ItensOrcamentoTable> {
  $$ItensOrcamentoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nomeServico =>
      $composableBuilder(column: $table.nomeServico, builder: (column) => column);

  GeneratedColumn<double> get metragem => $composableBuilder(column: $table.metragem, builder: (column) => column);

  GeneratedColumn<double> get precoM2 => $composableBuilder(column: $table.precoM2, builder: (column) => column);

  $$OrcamentosTableAnnotationComposer get orcamentoId {
    final $$OrcamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicosTableAnnotationComposer get servicoId {
    final $$ServicosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.servicoId,
      referencedTable: $db.servicos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ServicosTableAnnotationComposer(
            $db: $db,
            $table: $db.servicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensOrcamentoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItensOrcamentoTable,
          ItemOrcamento,
          $$ItensOrcamentoTableFilterComposer,
          $$ItensOrcamentoTableOrderingComposer,
          $$ItensOrcamentoTableAnnotationComposer,
          $$ItensOrcamentoTableCreateCompanionBuilder,
          $$ItensOrcamentoTableUpdateCompanionBuilder,
          (ItemOrcamento, $$ItensOrcamentoTableReferences),
          ItemOrcamento,
          PrefetchHooks Function({bool orcamentoId, bool servicoId})
        > {
  $$ItensOrcamentoTableTableManager(_$AppDatabase db, $ItensOrcamentoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ItensOrcamentoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ItensOrcamentoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ItensOrcamentoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> orcamentoId = const Value.absent(),
                Value<int?> servicoId = const Value.absent(),
                Value<String> nomeServico = const Value.absent(),
                Value<double> metragem = const Value.absent(),
                Value<double> precoM2 = const Value.absent(),
              }) => ItensOrcamentoCompanion(
                id: id,
                orcamentoId: orcamentoId,
                servicoId: servicoId,
                nomeServico: nomeServico,
                metragem: metragem,
                precoM2: precoM2,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int orcamentoId,
                Value<int?> servicoId = const Value.absent(),
                required String nomeServico,
                required double metragem,
                required double precoM2,
              }) => ItensOrcamentoCompanion.insert(
                id: id,
                orcamentoId: orcamentoId,
                servicoId: servicoId,
                nomeServico: nomeServico,
                metragem: metragem,
                precoM2: precoM2,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItensOrcamentoTable, ItemOrcamento>(table),
                  $$ItensOrcamentoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orcamentoId = false, servicoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orcamentoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.orcamentoId,
                        referencedTable: $$ItensOrcamentoTableReferences._orcamentoIdTable(db),
                        referencedColumn: $$ItensOrcamentoTableReferences._orcamentoIdTable(db).id,
                      ) as T;
                    }
                    if (servicoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.servicoId,
                        referencedTable: $$ItensOrcamentoTableReferences._servicoIdTable(db),
                        referencedColumn: $$ItensOrcamentoTableReferences._servicoIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ItensOrcamentoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItensOrcamentoTable,
      ItemOrcamento,
      $$ItensOrcamentoTableFilterComposer,
      $$ItensOrcamentoTableOrderingComposer,
      $$ItensOrcamentoTableAnnotationComposer,
      $$ItensOrcamentoTableCreateCompanionBuilder,
      $$ItensOrcamentoTableUpdateCompanionBuilder,
      (ItemOrcamento, $$ItensOrcamentoTableReferences),
      ItemOrcamento,
      PrefetchHooks Function({bool orcamentoId, bool servicoId})
    >;
typedef $$PagamentosTableCreateCompanionBuilder = PagamentosCompanion Function({
  Value<int> id,
  required int orcamentoId,
  Value<int> numeroParcela,
  required double valor,
  required DateTime vencimento,
  Value<FormaPagamento> forma,
  Value<DateTime?> recebidoEm,
});
typedef $$PagamentosTableUpdateCompanionBuilder = PagamentosCompanion Function({
  Value<int> id,
  Value<int> orcamentoId,
  Value<int> numeroParcela,
  Value<double> valor,
  Value<DateTime> vencimento,
  Value<FormaPagamento> forma,
  Value<DateTime?> recebidoEm,
});

final class $$PagamentosTableReferences extends BaseReferences<_$AppDatabase, $PagamentosTable, Pagamento> {
  $$PagamentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrcamentosTable _orcamentoIdTable(_$AppDatabase db) =>
      db.orcamentos.createAlias('pagamentos__orcamento_id__orcamentos__id');

  $$OrcamentosTableProcessedTableManager get orcamentoId {
    final $_column = $_itemColumn<int>('orcamento_id')!;

    final manager = $$OrcamentosTableTableManager($_db, $_db.orcamentos).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orcamentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PagamentosTableFilterComposer extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get numeroParcela =>
      $composableBuilder(column: $table.numeroParcela, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get vencimento =>
      $composableBuilder(column: $table.vencimento, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<FormaPagamento, FormaPagamento, String> get forma =>
      $composableBuilder(column: $table.forma, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<DateTime> get recebidoEm =>
      $composableBuilder(column: $table.recebidoEm, builder: (column) => ColumnFilters(column));

  $$OrcamentosTableFilterComposer get orcamentoId {
    final $$OrcamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableFilterComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableOrderingComposer extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get numeroParcela =>
      $composableBuilder(column: $table.numeroParcela, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get vencimento =>
      $composableBuilder(column: $table.vencimento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get forma =>
      $composableBuilder(column: $table.forma, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recebidoEm =>
      $composableBuilder(column: $table.recebidoEm, builder: (column) => ColumnOrderings(column));

  $$OrcamentosTableOrderingComposer get orcamentoId {
    final $$OrcamentosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableOrderingComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableAnnotationComposer extends Composer<_$AppDatabase, $PagamentosTable> {
  $$PagamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get numeroParcela =>
      $composableBuilder(column: $table.numeroParcela, builder: (column) => column);

  GeneratedColumn<double> get valor => $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<DateTime> get vencimento =>
      $composableBuilder(column: $table.vencimento, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FormaPagamento, String> get forma =>
      $composableBuilder(column: $table.forma, builder: (column) => column);

  GeneratedColumn<DateTime> get recebidoEm =>
      $composableBuilder(column: $table.recebidoEm, builder: (column) => column);

  $$OrcamentosTableAnnotationComposer get orcamentoId {
    final $$OrcamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PagamentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PagamentosTable,
          Pagamento,
          $$PagamentosTableFilterComposer,
          $$PagamentosTableOrderingComposer,
          $$PagamentosTableAnnotationComposer,
          $$PagamentosTableCreateCompanionBuilder,
          $$PagamentosTableUpdateCompanionBuilder,
          (Pagamento, $$PagamentosTableReferences),
          Pagamento,
          PrefetchHooks Function({bool orcamentoId})
        > {
  $$PagamentosTableTableManager(_$AppDatabase db, $PagamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PagamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PagamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PagamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> orcamentoId = const Value.absent(),
                Value<int> numeroParcela = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<DateTime> vencimento = const Value.absent(),
                Value<FormaPagamento> forma = const Value.absent(),
                Value<DateTime?> recebidoEm = const Value.absent(),
              }) => PagamentosCompanion(
                id: id,
                orcamentoId: orcamentoId,
                numeroParcela: numeroParcela,
                valor: valor,
                vencimento: vencimento,
                forma: forma,
                recebidoEm: recebidoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int orcamentoId,
                Value<int> numeroParcela = const Value.absent(),
                required double valor,
                required DateTime vencimento,
                Value<FormaPagamento> forma = const Value.absent(),
                Value<DateTime?> recebidoEm = const Value.absent(),
              }) => PagamentosCompanion.insert(
                id: id,
                orcamentoId: orcamentoId,
                numeroParcela: numeroParcela,
                valor: valor,
                vencimento: vencimento,
                forma: forma,
                recebidoEm: recebidoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$PagamentosTable, Pagamento>(table), $$PagamentosTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({orcamentoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orcamentoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.orcamentoId,
                        referencedTable: $$PagamentosTableReferences._orcamentoIdTable(db),
                        referencedColumn: $$PagamentosTableReferences._orcamentoIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PagamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PagamentosTable,
      Pagamento,
      $$PagamentosTableFilterComposer,
      $$PagamentosTableOrderingComposer,
      $$PagamentosTableAnnotationComposer,
      $$PagamentosTableCreateCompanionBuilder,
      $$PagamentosTableUpdateCompanionBuilder,
      (Pagamento, $$PagamentosTableReferences),
      Pagamento,
      PrefetchHooks Function({bool orcamentoId})
    >;
typedef $$CustosTableCreateCompanionBuilder = CustosCompanion Function({
  Value<int> id,
  required int orcamentoId,
  required String descricao,
  Value<TipoCusto> tipo,
  required double valor,
  required DateTime data,
});
typedef $$CustosTableUpdateCompanionBuilder = CustosCompanion Function({
  Value<int> id,
  Value<int> orcamentoId,
  Value<String> descricao,
  Value<TipoCusto> tipo,
  Value<double> valor,
  Value<DateTime> data,
});

final class $$CustosTableReferences extends BaseReferences<_$AppDatabase, $CustosTable, Custo> {
  $$CustosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrcamentosTable _orcamentoIdTable(_$AppDatabase db) =>
      db.orcamentos.createAlias('custos__orcamento_id__orcamentos__id');

  $$OrcamentosTableProcessedTableManager get orcamentoId {
    final $_column = $_itemColumn<int>('orcamento_id')!;

    final manager = $$OrcamentosTableTableManager($_db, $_db.orcamentos).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orcamentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CustosTableFilterComposer extends Composer<_$AppDatabase, $CustosTable> {
  $$CustosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoCusto, TipoCusto, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get data =>
      $composableBuilder(column: $table.data, builder: (column) => ColumnFilters(column));

  $$OrcamentosTableFilterComposer get orcamentoId {
    final $$OrcamentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableFilterComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustosTableOrderingComposer extends Composer<_$AppDatabase, $CustosTable> {
  $$CustosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get data =>
      $composableBuilder(column: $table.data, builder: (column) => ColumnOrderings(column));

  $$OrcamentosTableOrderingComposer get orcamentoId {
    final $$OrcamentosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableOrderingComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustosTableAnnotationComposer extends Composer<_$AppDatabase, $CustosTable> {
  $$CustosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao => $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoCusto, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get valor => $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<DateTime> get data => $composableBuilder(column: $table.data, builder: (column) => column);

  $$OrcamentosTableAnnotationComposer get orcamentoId {
    final $$OrcamentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orcamentoId,
      referencedTable: $db.orcamentos,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrcamentosTableAnnotationComposer(
            $db: $db,
            $table: $db.orcamentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustosTable,
          Custo,
          $$CustosTableFilterComposer,
          $$CustosTableOrderingComposer,
          $$CustosTableAnnotationComposer,
          $$CustosTableCreateCompanionBuilder,
          $$CustosTableUpdateCompanionBuilder,
          (Custo, $$CustosTableReferences),
          Custo,
          PrefetchHooks Function({bool orcamentoId})
        > {
  $$CustosTableTableManager(_$AppDatabase db, $CustosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CustosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CustosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CustosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> orcamentoId = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<TipoCusto> tipo = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<DateTime> data = const Value.absent(),
              }) => CustosCompanion(
                id: id,
                orcamentoId: orcamentoId,
                descricao: descricao,
                tipo: tipo,
                valor: valor,
                data: data,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int orcamentoId,
                required String descricao,
                Value<TipoCusto> tipo = const Value.absent(),
                required double valor,
                required DateTime data,
              }) => CustosCompanion.insert(
                id: id,
                orcamentoId: orcamentoId,
                descricao: descricao,
                tipo: tipo,
                valor: valor,
                data: data,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable<$CustosTable, Custo>(table), $$CustosTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({orcamentoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orcamentoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.orcamentoId,
                        referencedTable: $$CustosTableReferences._orcamentoIdTable(db),
                        referencedColumn: $$CustosTableReferences._orcamentoIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CustosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustosTable,
      Custo,
      $$CustosTableFilterComposer,
      $$CustosTableOrderingComposer,
      $$CustosTableAnnotationComposer,
      $$CustosTableCreateCompanionBuilder,
      $$CustosTableUpdateCompanionBuilder,
      (Custo, $$CustosTableReferences),
      Custo,
      PrefetchHooks Function({bool orcamentoId})
    >;
typedef $$AgendamentosTableCreateCompanionBuilder = AgendamentosCompanion Function({
  Value<int> id,
  Value<int?> clienteId,
  required String nome,
  Value<String> local,
  Value<String> telefone,
  required DateTime dataHora,
  Value<TipoCompromisso> tipo,
  Value<String> observacoes,
  Value<bool> concluido,
});
typedef $$AgendamentosTableUpdateCompanionBuilder = AgendamentosCompanion Function({
  Value<int> id,
  Value<int?> clienteId,
  Value<String> nome,
  Value<String> local,
  Value<String> telefone,
  Value<DateTime> dataHora,
  Value<TipoCompromisso> tipo,
  Value<String> observacoes,
  Value<bool> concluido,
});

final class $$AgendamentosTableReferences extends BaseReferences<_$AppDatabase, $AgendamentosTable, Agendamento> {
  $$AgendamentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientesTable _clienteIdTable(_$AppDatabase db) =>
      db.clientes.createAlias('agendamentos__cliente_id__clientes__id');

  $$ClientesTableProcessedTableManager? get clienteId {
    final $_column = $_itemColumn<int>('cliente_id');
    if ($_column == null) return null;
    final manager = $$ClientesTableTableManager($_db, $_db.clientes).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AgendamentosTableFilterComposer extends Composer<_$AppDatabase, $AgendamentosTable> {
  $$AgendamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get local =>
      $composableBuilder(column: $table.local, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dataHora =>
      $composableBuilder(column: $table.dataHora, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TipoCompromisso, TipoCompromisso, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get concluido =>
      $composableBuilder(column: $table.concluido, builder: (column) => ColumnFilters(column));

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgendamentosTableOrderingComposer extends Composer<_$AppDatabase, $AgendamentosTable> {
  $$AgendamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get local =>
      $composableBuilder(column: $table.local, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dataHora =>
      $composableBuilder(column: $table.dataHora, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get concluido =>
      $composableBuilder(column: $table.concluido, builder: (column) => ColumnOrderings(column));

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgendamentosTableAnnotationComposer extends Composer<_$AppDatabase, $AgendamentosTable> {
  $$AgendamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get local => $composableBuilder(column: $table.local, builder: (column) => column);

  GeneratedColumn<String> get telefone => $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<DateTime> get dataHora => $composableBuilder(column: $table.dataHora, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoCompromisso, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get observacoes =>
      $composableBuilder(column: $table.observacoes, builder: (column) => column);

  GeneratedColumn<bool> get concluido => $composableBuilder(column: $table.concluido, builder: (column) => column);

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgendamentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AgendamentosTable,
          Agendamento,
          $$AgendamentosTableFilterComposer,
          $$AgendamentosTableOrderingComposer,
          $$AgendamentosTableAnnotationComposer,
          $$AgendamentosTableCreateCompanionBuilder,
          $$AgendamentosTableUpdateCompanionBuilder,
          (Agendamento, $$AgendamentosTableReferences),
          Agendamento,
          PrefetchHooks Function({bool clienteId})
        > {
  $$AgendamentosTableTableManager(_$AppDatabase db, $AgendamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$AgendamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$AgendamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$AgendamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> clienteId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> local = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                Value<DateTime> dataHora = const Value.absent(),
                Value<TipoCompromisso> tipo = const Value.absent(),
                Value<String> observacoes = const Value.absent(),
                Value<bool> concluido = const Value.absent(),
              }) => AgendamentosCompanion(
                id: id,
                clienteId: clienteId,
                nome: nome,
                local: local,
                telefone: telefone,
                dataHora: dataHora,
                tipo: tipo,
                observacoes: observacoes,
                concluido: concluido,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> clienteId = const Value.absent(),
                required String nome,
                Value<String> local = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                required DateTime dataHora,
                Value<TipoCompromisso> tipo = const Value.absent(),
                Value<String> observacoes = const Value.absent(),
                Value<bool> concluido = const Value.absent(),
              }) => AgendamentosCompanion.insert(
                id: id,
                clienteId: clienteId,
                nome: nome,
                local: local,
                telefone: telefone,
                dataHora: dataHora,
                tipo: tipo,
                observacoes: observacoes,
                concluido: concluido,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable<$AgendamentosTable, Agendamento>(table), $$AgendamentosTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({clienteId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (clienteId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.clienteId,
                        referencedTable: $$AgendamentosTableReferences._clienteIdTable(db),
                        referencedColumn: $$AgendamentosTableReferences._clienteIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AgendamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AgendamentosTable,
      Agendamento,
      $$AgendamentosTableFilterComposer,
      $$AgendamentosTableOrderingComposer,
      $$AgendamentosTableAnnotationComposer,
      $$AgendamentosTableCreateCompanionBuilder,
      $$AgendamentosTableUpdateCompanionBuilder,
      (Agendamento, $$AgendamentosTableReferences),
      Agendamento,
      PrefetchHooks Function({bool clienteId})
    >;
typedef $$ConfiguracoesTableCreateCompanionBuilder = ConfiguracoesCompanion Function({
  Value<int> id,
  Value<String> nomePrestador,
  Value<String> documento,
  Value<String> telefone,
  Value<String> email,
  Value<Uint8List?> logo,
  Value<Uint8List?> assinatura,
});
typedef $$ConfiguracoesTableUpdateCompanionBuilder = ConfiguracoesCompanion Function({
  Value<int> id,
  Value<String> nomePrestador,
  Value<String> documento,
  Value<String> telefone,
  Value<String> email,
  Value<Uint8List?> logo,
  Value<Uint8List?> assinatura,
});

class $$ConfiguracoesTableFilterComposer extends Composer<_$AppDatabase, $ConfiguracoesTable> {
  $$ConfiguracoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nomePrestador =>
      $composableBuilder(column: $table.nomePrestador, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get documento =>
      $composableBuilder(column: $table.documento, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<Uint8List> get logo =>
      $composableBuilder(column: $table.logo, builder: (column) => ColumnFilters(column));

  ColumnFilters<Uint8List> get assinatura =>
      $composableBuilder(column: $table.assinatura, builder: (column) => ColumnFilters(column));
}

class $$ConfiguracoesTableOrderingComposer extends Composer<_$AppDatabase, $ConfiguracoesTable> {
  $$ConfiguracoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomePrestador =>
      $composableBuilder(column: $table.nomePrestador, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get documento =>
      $composableBuilder(column: $table.documento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<Uint8List> get logo =>
      $composableBuilder(column: $table.logo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<Uint8List> get assinatura =>
      $composableBuilder(column: $table.assinatura, builder: (column) => ColumnOrderings(column));
}

class $$ConfiguracoesTableAnnotationComposer extends Composer<_$AppDatabase, $ConfiguracoesTable> {
  $$ConfiguracoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nomePrestador =>
      $composableBuilder(column: $table.nomePrestador, builder: (column) => column);

  GeneratedColumn<String> get documento => $composableBuilder(column: $table.documento, builder: (column) => column);

  GeneratedColumn<String> get telefone => $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get email => $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<Uint8List> get logo => $composableBuilder(column: $table.logo, builder: (column) => column);

  GeneratedColumn<Uint8List> get assinatura =>
      $composableBuilder(column: $table.assinatura, builder: (column) => column);
}

class $$ConfiguracoesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConfiguracoesTable,
          Prestador,
          $$ConfiguracoesTableFilterComposer,
          $$ConfiguracoesTableOrderingComposer,
          $$ConfiguracoesTableAnnotationComposer,
          $$ConfiguracoesTableCreateCompanionBuilder,
          $$ConfiguracoesTableUpdateCompanionBuilder,
          (Prestador, BaseReferences<_$AppDatabase, $ConfiguracoesTable, Prestador>),
          Prestador,
          PrefetchHooks Function()
        > {
  $$ConfiguracoesTableTableManager(_$AppDatabase db, $ConfiguracoesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ConfiguracoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ConfiguracoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ConfiguracoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nomePrestador = const Value.absent(),
                Value<String> documento = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<Uint8List?> logo = const Value.absent(),
                Value<Uint8List?> assinatura = const Value.absent(),
              }) => ConfiguracoesCompanion(
                id: id,
                nomePrestador: nomePrestador,
                documento: documento,
                telefone: telefone,
                email: email,
                logo: logo,
                assinatura: assinatura,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nomePrestador = const Value.absent(),
                Value<String> documento = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<Uint8List?> logo = const Value.absent(),
                Value<Uint8List?> assinatura = const Value.absent(),
              }) => ConfiguracoesCompanion.insert(
                id: id,
                nomePrestador: nomePrestador,
                documento: documento,
                telefone: telefone,
                email: email,
                logo: logo,
                assinatura: assinatura,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConfiguracoesTable, Prestador>(table),
                  BaseReferences<_$AppDatabase, $ConfiguracoesTable, Prestador>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConfiguracoesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConfiguracoesTable,
      Prestador,
      $$ConfiguracoesTableFilterComposer,
      $$ConfiguracoesTableOrderingComposer,
      $$ConfiguracoesTableAnnotationComposer,
      $$ConfiguracoesTableCreateCompanionBuilder,
      $$ConfiguracoesTableUpdateCompanionBuilder,
      (Prestador, BaseReferences<_$AppDatabase, $ConfiguracoesTable, Prestador>),
      Prestador,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClientesTableTableManager get clientes => $$ClientesTableTableManager(_db, _db.clientes);
  $$ServicosTableTableManager get servicos => $$ServicosTableTableManager(_db, _db.servicos);
  $$OrcamentosTableTableManager get orcamentos => $$OrcamentosTableTableManager(_db, _db.orcamentos);
  $$ItensOrcamentoTableTableManager get itensOrcamento => $$ItensOrcamentoTableTableManager(_db, _db.itensOrcamento);
  $$PagamentosTableTableManager get pagamentos => $$PagamentosTableTableManager(_db, _db.pagamentos);
  $$CustosTableTableManager get custos => $$CustosTableTableManager(_db, _db.custos);
  $$AgendamentosTableTableManager get agendamentos => $$AgendamentosTableTableManager(_db, _db.agendamentos);
  $$ConfiguracoesTableTableManager get configuracoes => $$ConfiguracoesTableTableManager(_db, _db.configuracoes);
}
