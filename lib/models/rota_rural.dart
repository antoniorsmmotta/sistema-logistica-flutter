import 'entrega.dart';

class RotaRural extends Entrega {
  final double distanciaKm;
  final String endereco;

  RotaRural({
    required super.idEntrega,
    required super.dataPrevista,
    required super.cliente,
    super.veiculo,
    super.entregador,
    required this.distanciaKm,
    required this.endereco,
  });

  @override
  double custo() => distanciaKm * 3.50;

  @override
  String get tipoModalidade => 'Rota Rural (${distanciaKm.toStringAsFixed(1)} km)';

  @override
  Map<String, dynamic> toMap() => {
        'tipo': 'rural',
        'idEntrega': idEntrega,
        'dataPrevista': dataPrevista.toIso8601String(),
        'cliente': cliente.toMap(),
        'distanciaKm': distanciaKm,
        'endereco': endereco,
      };
}