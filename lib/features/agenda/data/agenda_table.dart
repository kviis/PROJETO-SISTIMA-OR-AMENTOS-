import 'package:drift/drift.dart';

import '../../clientes/data/clientes_table.dart';
import '../domain/agendamento.dart';

@UseRowClass(Agendamento)
class Agendamentos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clienteId => integer().nullable().references(Clientes, #id, onDelete: KeyAction.setNull)();
  TextColumn get nome => text().withLength(min: 1, max: 200)();
  TextColumn get local => text().withDefault(const Constant(''))();
  TextColumn get telefone => text().withDefault(const Constant(''))();
  DateTimeColumn get dataHora => dateTime()();
  TextColumn get tipo => textEnum<TipoCompromisso>().withDefault(Constant(TipoCompromisso.visitaOrcamento.name))();
  TextColumn get observacoes => text().withDefault(const Constant(''))();
  BoolColumn get concluido => boolean().withDefault(const Constant(false))();
}
