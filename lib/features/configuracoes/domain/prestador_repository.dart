import 'prestador.dart';

abstract interface class PrestadorRepository {
  Future<Prestador> carregar();

  Future<void> salvar(Prestador prestador);
}
