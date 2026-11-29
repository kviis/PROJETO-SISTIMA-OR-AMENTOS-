import 'package:drift/drift.dart';

import '../domain/servico.dart';

@UseRowClass(Servico)
class Servicos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text().withLength(min: 1, max: 120)();
  TextColumn get categoria => textEnum<CategoriaServico>()();
  TextColumn get descricao => text().withDefault(const Constant(''))();
  RealColumn get precoM2 => real().withDefault(const Constant(0))();
  BoolColumn get ativo => boolean().withDefault(const Constant(true))();
}
