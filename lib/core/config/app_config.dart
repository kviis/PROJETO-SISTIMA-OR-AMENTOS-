/// Configurações gerais do sistema.
///
/// Centraliza valores que podem mudar por cliente ou por versão,
/// para não ficarem espalhados pelo código.
abstract final class AppConfig {
  /// Nome exibido no app e na janela do desktop.
  static const nomeApp = 'Silva Pinturas';

  /// Nome do arquivo do banco de dados local (SQLite).
  static const nomeBanco = 'precificador';

  /// Locale padrão: datas, moeda e números no formato brasileiro.
  static const locale = 'pt_BR';

  /// Máximo de parcelas no cartão de crédito.
  static const maxParcelasCartao = 12;

  /// Largura (px) a partir da qual o app usa o layout de desktop (menu lateral).
  static const larguraDesktop = 720.0;

  /// Largura máxima do conteúdo em telas grandes.
  static const larguraMaxConteudo = 860.0;
}
