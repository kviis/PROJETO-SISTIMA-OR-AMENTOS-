import 'package:drift/drift.dart';

import '../domain/prestador.dart';

/// Tabela de linha única (id = 1) com os dados do prestador.
@UseRowClass(Prestador)
class Configuracoes extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get nomePrestador => text().withDefault(const Constant(''))();
  TextColumn get documento => text().withDefault(const Constant(''))();
  TextColumn get telefone => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  BlobColumn get logo => blob().nullable()();
  BlobColumn get assinatura => blob().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
