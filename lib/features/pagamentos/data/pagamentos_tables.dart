import 'package:drift/drift.dart';

import '../../orcamentos/data/orcamentos_tables.dart';
import '../../orcamentos/domain/orcamento.dart';
import '../domain/pagamento.dart';

@UseRowClass(Pagamento)
class Pagamentos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get orcamentoId => integer().references(Orcamentos, #id, onDelete: KeyAction.cascade)();
  IntColumn get numeroParcela => integer().withDefault(const Constant(1))();
  RealColumn get valor => real()();
  DateTimeColumn get vencimento => dateTime()();
  TextColumn get forma => textEnum<FormaPagamento>().withDefault(Constant(FormaPagamento.pix.name))();
  DateTimeColumn get recebidoEm => dateTime().nullable()();
}

@UseRowClass(Custo)
class Custos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get orcamentoId => integer().references(Orcamentos, #id, onDelete: KeyAction.cascade)();
  TextColumn get descricao => text()();
  TextColumn get tipo => textEnum<TipoCusto>().withDefault(Constant(TipoCusto.outros.name))();
  RealColumn get valor => real()();
  DateTimeColumn get data => dateTime()();
}
