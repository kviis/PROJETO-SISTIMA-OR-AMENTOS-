import 'agendamento.dart';

abstract interface class AgendaRepository {
  /// Compromissos a partir de [desde], em ordem de data.
  Stream<List<Agendamento>> observarAPartirDe(DateTime desde);

  Future<int> salvar(Agendamento agendamento);

  Future<void> excluir(int id);
}
