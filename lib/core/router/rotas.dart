/// Caminhos de navegação do app. Use sempre estas constantes/funções
/// (`context.go(Rotas.clientes)`) em vez de escrever o caminho à mão.
abstract final class Rotas {
  static const inicio = '/inicio';

  static const orcamentos = '/orcamentos';
  static const novoOrcamento = '/orcamentos/novo';
  static String orcamento(int id) => '/orcamentos/$id';
  static String pdf(int id) => '/orcamentos/$id/pdf';
  static String pagamentos(int id) => '/orcamentos/$id/pagamentos';

  static const agenda = '/agenda';
  static const clientes = '/clientes';

  static const ajustes = '/ajustes';
  static const precos = '/ajustes/precos';
  static const prestador = '/ajustes/prestador';
}
