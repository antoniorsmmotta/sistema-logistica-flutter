import 'cliente.dart';
import 'veiculo.dart';
import 'entregador.dart';

abstract class Entrega {
  final int _idEntrega; // Atributo privado com get
  final DateTime dataPrevista;
  final Cliente cliente;
  final Veiculo? veiculo; // Pode ser nulo (0..1)
  final Entregador? entregador; // Pode ser nulo (0..1)

  Entrega({
    required int idEntrega,
    required this.dataPrevista,
    required this.cliente,
    this.veiculo,
    this.entregador,
  }) : _idEntrega = idEntrega;

  int get idEntrega => _idEntrega;

  // Método polimórfico do diagrama
  double custo();

  // Método auxiliar para exibir o tipo na tela
  String get tipoModalidade;
}