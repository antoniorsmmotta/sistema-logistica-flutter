import 'cliente.dart';
import 'veiculo.dart';
import 'entregador.dart';
import 'rota_urbana.dart';
import 'rota_rural.dart';
import 'retirada.dart';

abstract class Entrega {
  final int _idEntrega;
  final DateTime dataPrevista;
  final Cliente cliente;
  final Veiculo? veiculo;
  final Entregador? entregador;

  Entrega({
    required int idEntrega,
    required this.dataPrevista,
    required this.cliente,
    this.veiculo,
    this.entregador,
  }) : _idEntrega = idEntrega;

  int get idEntrega => _idEntrega;

  double custo();
  String get tipoModalidade;

  // Converte para Map para salvar no armazenamento local
  Map<String, dynamic> toMap();

  // Reconstrói a subclasse correta ao ler do armazenamento local
  factory Entrega.fromMap(Map<String, dynamic> map) {
    final tipo = map['tipo'];
    final cliente = Cliente.fromMap(Map<String, dynamic>.from(map['cliente']));
    final data = DateTime.parse(map['dataPrevista']);

    if (tipo == 'urbana') {
      return RotaUrbana(
        idEntrega: map['idEntrega'],
        dataPrevista: data,
        cliente: cliente,
        bairro: map['bairro'],
        endereco: map['endereco'],
        taxaFixa: (map['taxaFixa'] as num).toDouble(),
      );
    } else if (tipo == 'rural') {
      return RotaRural(
        idEntrega: map['idEntrega'],
        dataPrevista: data,
        cliente: cliente,
        distanciaKm: (map['distanciaKm'] as num).toDouble(),
        endereco: map['endereco'],
      );
    } else {
      return Retirada(
        idEntrega: map['idEntrega'],
        dataPrevista: data,
        cliente: cliente,
        codigoAutorizacao: map['codigoAutorizacao'],
        horarioPrevisto: DateTime.parse(map['horarioPrevisto']),
        horarioRetirada: map['horarioRetirada'] != null
            ? DateTime.parse(map['horarioRetirada'])
            : null,
        status: map['status'],
      );
    }
  }
}