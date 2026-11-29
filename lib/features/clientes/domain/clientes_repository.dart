import 'cliente.dart';

/// Contrato de acesso aos clientes. A tela depende só desta interface;
/// a implementação (banco local, nuvem) pode ser trocada sem mexer na tela.
abstract interface class ClientesRepository {
  Stream<List<Cliente>> observarTodos();

  /// Insere (id == 0) ou atualiza. Retorna o id salvo.
  Future<int> salvar(Cliente cliente);

  /// Lança AppException se o cliente tiver orçamentos.
  Future<void> excluir(int id);
}
