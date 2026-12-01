import 'package:flutter/material.dart';
import 'models/cliente.dart';
import 'models/veiculo.dart';
import 'models/entregador.dart';
import 'models/entrega.dart';
import 'models/rota_urbana.dart';
import 'models/rota_rural.dart';
import 'models/retirada.dart';

void main() {
  runApp(const DistribuidoraApp());
}

class DistribuidoraApp extends StatelessWidget {
  const DistribuidoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Distribuidora de Bebidas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber.shade800),
        useMaterial3: true,
      ),
      home: const TelaEntregas(),
    );
  }
}

class TelaEntregas extends StatelessWidget {
  const TelaEntregas({super.key});

  @override
  Widget build(BuildContext context) {
    // Objetos base do sistema
    final cliente1 = Cliente(
      nome: 'Bar do Zé',
      cpf: '111.222.333-44',
      endereco: 'Rua Principal, 120 - Centro',
    );
    final cliente2 = Cliente(
      nome: 'Mercearia Silva',
      cpf: '222.333.444-55',
      endereco: 'Av. Beira Rio, 45 - Lia Márcia',
    );
    final cliente3 = Cliente(
      nome: 'Sítio Boa Esperança',
      cpf: '333.444.555-66',
      endereco: 'Estrada de Rosal, km 12',
    );
    final cliente4 = Cliente(
      nome: 'Conveniência 24h',
      cpf: '444.555.666-77',
      endereco: 'Praça Governador Portela, 88',
    );
    final cliente5 = Cliente(
      nome: 'Fazenda Santa Clara',
      cpf: '555.666.777-88',
      endereco: 'Estrada do Carabuçu, km 18',
    );

    final caminhao1 = Veiculo(
      placa: 'RJA-4B21',
      modelo: 'VW Delivery 9.170',
      capacidadeMax: 50,
      disponibilidadeV: 'Em Rota',
    );

    final entregador1 = Entregador(
      nome: 'Marcos Oliveira',
      cpf: '999.888.777-66',
      idEntregador: 101,
      disponibilidade: 'Ocupado',
    );

    // Lista polimórfica de Entrega com mais de 5 objetos (exigência E1)
    final List<Entrega> listaEntregas = [
      RotaUrbana(
        idEntrega: 1001,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: cliente1,
        veiculo: caminhao1,
        entregador: entregador1,
        bairro: 'Centro',
        endereco: cliente1.endereco,
        taxaFixa: 15.00,
      ),
      RotaRural(
        idEntrega: 1002,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: cliente3,
        veiculo: caminhao1,
        entregador: entregador1,
        distanciaKm: 12.0,
        endereco: cliente3.endereco,
      ),
      Retirada(
        idEntrega: 1003,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: cliente4,
        codigoAutorizacao: 'RET-908',
        horarioPrevisto: DateTime(2026, 11, 30, 14, 0),
        status: 'Aguardando Cliente',
      ),
      RotaUrbana(
        idEntrega: 1004,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: cliente2,
        veiculo: caminhao1,
        entregador: entregador1,
        bairro: 'Lia Márcia',
        endereco: cliente2.endereco,
        taxaFixa: 12.00,
      ),
      RotaRural(
        idEntrega: 1005,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: cliente5,
        veiculo: caminhao1,
        entregador: entregador1,
        distanciaKm: 18.0,
        endereco: cliente5.endereco,
      ),
       RotaUrbana(
        idEntrega: 1006,
        dataPrevista: DateTime(2026, 12, 01),
        cliente: cliente3,
        veiculo: caminhao1,
        entregador: entregador1,
        bairro: 'Oswaldo de Castro da Silveira',
        endereco: cliente1.endereco,
        taxaFixa: 18.00,
      ),
      Retirada(
        idEntrega: 1007,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: cliente1,
        codigoAutorizacao: 'RET-915',
        horarioPrevisto: DateTime(2026, 11, 30, 16, 30),
        horarioRetirada: DateTime(2026, 11, 30, 16, 15),
        status: 'Concluída',
      ),
      RotaUrbana(
        idEntrega: 1008,
        dataPrevista: DateTime(2026, 12, 01),
        cliente: cliente4,
        veiculo: caminhao1,
        entregador: entregador1,
        bairro: 'Centro',
        endereco: cliente4.endereco,
        taxaFixa: 15.00,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Distribuidora de Bebidas - Entregas'),
        backgroundColor: Colors.amber.shade800,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: listaEntregas.length,
        itemBuilder: (context, index) {
          final entrega = listaEntregas[index];
          final valorFrete = entrega.custo().toStringAsFixed(2);

          // Ícone diferente conforme a subclasse
          IconData icone = Icons.local_shipping;
          if (entrega is RotaRural) {
            icone = Icons.agriculture;
          } else if (entrega is Retirada) {
            icone = Icons.storefront;
          }

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Icon(icone, color: Colors.amber.shade900, size: 32),
              // Informação 1: ID e Nome do Cliente
              title: Text(
                '#${entrega.idEntrega} - ${entrega.cliente.nome}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              // Informações 2 e 3: Modalidade, Custo calculado e Veículo/Entregador
              subtitle: Text(
                'Modalidade: ${entrega.tipoModalidade}\n'
                'Custo: R\$ $valorFrete | Veículo: ${entrega.veiculo?.placa ?? "Retirada Local"}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
