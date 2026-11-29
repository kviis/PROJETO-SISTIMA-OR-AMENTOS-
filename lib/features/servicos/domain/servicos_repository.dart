import 'servico.dart';

abstract interface class ServicosRepository {
  Stream<List<Servico>> observarTodos({bool apenasAtivos = false});

  /// Insere (id == 0) ou atualiza. Retorna o id salvo.
  Future<int> salvar(Servico servico);
}
