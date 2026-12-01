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

  // Regra de negócio: cobra R$ 3,50 por km rodado na zona rural
  @override
  double custo() {
    return distanciaKm * 3.50;
  }

  @override
  String get tipoModalidade => 'Rota Rural (${distanciaKm.toStringAsFixed(1)} km)';
}