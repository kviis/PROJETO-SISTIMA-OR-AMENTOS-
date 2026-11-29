import 'package:drift/drift.dart';

import '../domain/cliente.dart';

@UseRowClass(Cliente)
class Clientes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text().withLength(min: 1, max: 200)();
  TextColumn get tipo => textEnum<TipoCliente>().withDefault(Constant(TipoCliente.residencial.name))();
  TextColumn get telefone => text().withDefault(const Constant(''))();
  TextColumn get endereco => text().withDefault(const Constant(''))();
  TextColumn get observacoes => text().withDefault(const Constant(''))();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
}
