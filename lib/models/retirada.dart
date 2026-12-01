import 'entrega.dart';

class Retirada extends Entrega {
  final String codigoAutorizacao;
  final DateTime horarioPrevisto;
  final DateTime? horarioRetirada;
  final String status;

  Retirada({
    required super.idEntrega,
    required super.dataPrevista,
    required super.cliente,
    required this.codigoAutorizacao,
    required this.horarioPrevisto,
    this.horarioRetirada,
    required this.status,
  });

  @override
  double custo() => 0.0;

  @override
  String get tipoModalidade => 'Retirada no Depósito ($status)';

  @override
  Map<String, dynamic> toMap() => {
        'tipo': 'retirada',
        'idEntrega': idEntrega,
        'dataPrevista': dataPrevista.toIso8601String(),
        'cliente': cliente.toMap(),
        'codigoAutorizacao': codigoAutorizacao,
        'horarioPrevisto': horarioPrevisto.toIso8601String(),
        'horarioRetirada': horarioRetirada?.toIso8601String(),
        'status': status,
      };
}