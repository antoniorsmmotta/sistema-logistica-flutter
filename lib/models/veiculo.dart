import 'entrega.dart';

class Veiculo {
  final String placa;
  final String modelo;
  final int _capacidadeMax; // Atributo privado exigido na E1
  final String disponibilidadeV;
  final List<Entrega> entregasAlocadas = [];

  Veiculo({
    required this.placa,
    required this.modelo,
    required int capacidadeMax,
    required this.disponibilidadeV,
  }) : _capacidadeMax = capacidadeMax;

  // Getter para acessar o atributo privado
  int get capacidadeMax => _capacidadeMax;

  // Regra de negócio: verifica se o veículo comporta mais entregas
  bool adicionarEntrega(Entrega entrega) {
    if (entregasAlocadas.length >= _capacidadeMax) {
      return false; // Capacidade Excedida
    }
    entregasAlocadas.add(entrega);
    return true;
  }
}