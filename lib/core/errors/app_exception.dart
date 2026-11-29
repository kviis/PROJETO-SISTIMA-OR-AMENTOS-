/// Erro de regra de negócio, com mensagem pronta para mostrar ao usuário.
///
/// Repositórios lançam [AppException] quando uma operação não é permitida
/// (ex.: excluir cliente com orçamentos). As telas mostram [mensagem].
class AppException implements Exception {
  const AppException(this.mensagem);

  final String mensagem;

  @override
  String toString() => mensagem;
}
