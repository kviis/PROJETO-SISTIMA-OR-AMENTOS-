import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/agenda/data/agenda_table.dart';
import '../../features/agenda/domain/agendamento.dart';
import '../../features/clientes/data/clientes_table.dart';
import '../../features/clientes/domain/cliente.dart';
import '../../features/configuracoes/data/prestador_table.dart';
import '../../features/configuracoes/domain/prestador.dart';
import '../../features/orcamentos/data/orcamentos_tables.dart';
import '../../features/orcamentos/domain/orcamento.dart';
import '../../features/pagamentos/data/pagamentos_tables.dart';
import '../../features/pagamentos/domain/pagamento.dart';
import '../../features/servicos/data/servicos_table.dart';
import '../../features/servicos/domain/servico.dart';
import '../config/app_config.dart';

part 'app_database.g.dart';

/// Banco de dados local (SQLite via drift), único para o app inteiro.
///
/// Cada funcionalidade define suas tabelas em `features/<nome>/data/` e
/// o acesso fica nos repositórios. Esta classe só junta as tabelas e cuida
/// da criação e das migrações.
///
/// Ao mudar uma tabela: aumente [schemaVersion], escreva o passo em
/// [migration] e rode `dart run build_runner build`.
@DriftDatabase(
  tables: [Clientes, Servicos, Orcamentos, ItensOrcamento, Pagamentos, Custos, Agendamentos, Configuracoes],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: AppConfig.nomeBanco));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _popularDadosIniciais();
    },
    // onUpgrade: (m, de, para) async {
    //   if (de < 2) await m.addColumn(clientes, clientes.email);
    // },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _popularDadosIniciais() => batch((b) {
    b.insertAll(servicos, [
      for (final s in catalogoInicial)
        ServicosCompanion.insert(nome: s.nome, categoria: s.categoria, descricao: Value(s.descricao)),
    ]);
    b.insert(configuracoes, const ConfiguracoesCompanion(id: Value(1)));
  });
}
