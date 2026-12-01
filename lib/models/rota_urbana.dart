import 'entrega.dart';

class RotaUrbana extends Entrega {
  final String bairro;
  final String endereco;
  final double taxaFixa;

  RotaUrbana({
    required super.idEntrega,
    required super.dataPrevista,
    required super.cliente,
    super.veiculo,
    super.entregador,
    required this.bairro,
    required this.endereco,
    required this.taxaFixa,
  });

  @override
  double custo() => taxaFixa;

  @override
  String get tipoModalidade => 'Rota Urbana ($bairro)';

  @override
  Map<String, dynamic> toMap() => {
        'tipo': 'urbana',
        'idEntrega': idEntrega,
        'dataPrevista': dataPrevista.toIso8601String(),
        'cliente': cliente.toMap(),
        'bairro': bairro,
        'endereco': endereco,
        'taxaFixa': taxaFixa,
      };
}