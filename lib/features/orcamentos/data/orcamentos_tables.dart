import 'package:drift/drift.dart';

import '../../clientes/data/clientes_table.dart';
import '../../servicos/data/servicos_table.dart';
import '../domain/orcamento.dart';

@UseRowClass(Orcamento)
class Orcamentos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clienteId => integer().references(Clientes, #id)();
  TextColumn get local => text().withDefault(const Constant(''))();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get prazoConclusao => dateTime().nullable()();
  TextColumn get prazoPagamento => text().withDefault(const Constant(''))();
  TextColumn get formaPagamento => textEnum<FormaPagamento>().withDefault(Constant(FormaPagamento.pix.name))();
  IntColumn get parcelas => integer().withDefault(const Constant(1))();
  RealColumn get desconto => real().withDefault(const Constant(0))();
  BoolColumn get descontoPercentual => boolean().withDefault(const Constant(false))();
  TextColumn get status => textEnum<StatusOrcamento>().withDefault(Constant(StatusOrcamento.enviado.name))();
  TextColumn get observacoes => text().withDefault(const Constant(''))();
}

@UseRowClass(ItemOrcamento)
class ItensOrcamento extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get orcamentoId => integer().references(Orcamentos, #id, onDelete: KeyAction.cascade)();
  IntColumn get servicoId => integer().nullable().references(Servicos, #id, onDelete: KeyAction.setNull)();
  TextColumn get nomeServico => text()();
  RealColumn get metragem => real()();
  RealColumn get precoM2 => real()();
}
