import 'entrega.dart';

class Retirada extends Entrega {
  final String codigoAutorizacao;
  final DateTime horarioPrevisto;
  final DateTime? horarioRetirada; // Pode ser nulo antes do cliente retirar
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

  // Retirada presencial no depósito não tem taxa de entrega
  @override
  double custo() {
    return 0.0;
  }

  @override
  String get tipoModalidade => 'Retirada no Depósito ($status)';
}