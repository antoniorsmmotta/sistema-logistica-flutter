import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/cliente.dart';
import 'models/entrega.dart';
import 'models/rota_urbana.dart';
import 'models/rota_rural.dart';
import 'models/retirada.dart';
import 'screens/cadastro_entrega_screen.dart';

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

class TelaEntregas extends StatefulWidget {
  const TelaEntregas({super.key});

  @override
  State<TelaEntregas> createState() => _TelaEntregasState();
}

class _TelaEntregasState extends State<TelaEntregas> {
  List<Entrega> _listaEntregas = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarEntregas();
  }

  // Persistência: carrega dados salvos no SharedPreferences
  Future<void> _carregarEntregas() async {
    final prefs = await SharedPreferences.getInstance();
    final String? dadosSalvos = prefs.getString('entregas_salvas');

    if (dadosSalvos != null) {
      final List<dynamic> listaDecodificada = jsonDecode(dadosSalvos);
      setState(() {
        _listaEntregas = listaDecodificada
            .map((item) => Entrega.fromMap(Map<String, dynamic>.from(item)))
            .toList();
        _carregando = false;
      });
    } else {
      // Dados iniciais padrão na primeira abertura
      _listaEntregas = _dadosIniciais();
      await _salvarNoDispositivo();
      setState(() {
        _carregando = false;
      });
    }
  }

  // Persistência: salva a lista atualizada em JSON
  Future<void> _salvarNoDispositivo() async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString =
        jsonEncode(_listaEntregas.map((e) => e.toMap()).toList());
    await prefs.setString('entregas_salvas', jsonString);
  }

  List<Entrega> _dadosIniciais() {
    return [
      RotaUrbana(
        idEntrega: 1001,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: Cliente(
          nome: 'Bar do Zé',
          cpf: '111.222.333-44',
          endereco: 'Rua Principal, 120 - Centro',
        ),
        bairro: 'Centro',
        endereco: 'Rua Principal, 120 - Centro',
        taxaFixa: 15.00,
      ),
      RotaRural(
        idEntrega: 1002,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: Cliente(
          nome: 'Sítio Boa Esperança',
          cpf: '333.444.555-66',
          endereco: 'Estrada de Rosal, km 12',
        ),
        distanciaKm: 12.0,
        endereco: 'Estrada de Rosal, km 12',
      ),
      Retirada(
        idEntrega: 1003,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: Cliente(
          nome: 'Conveniência 24h',
          cpf: '444.555.666-77',
          endereco: 'Praça Governador Portela, 88',
        ),
        codigoAutorizacao: 'RET-908',
        horarioPrevisto: DateTime(2026, 11, 30, 14, 0),
        status: 'Aguardando Cliente',
      ),
      RotaUrbana(
        idEntrega: 1004,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: Cliente(
          nome: 'Mercearia Silva',
          cpf: '222.333.444-55',
          endereco: 'Av. Beira Rio, 45 - Lia Márcia',
        ),
        bairro: 'Lia Márcia',
        endereco: 'Av. Beira Rio, 45 - Lia Márcia',
        taxaFixa: 12.00,
      ),
      RotaRural(
        idEntrega: 1005,
        dataPrevista: DateTime(2026, 11, 30),
        cliente: Cliente(
          nome: 'Fazenda Santa Clara',
          cpf: '555.666.777-88',
          endereco: 'Estrada do Carabuçu, km 18',
        ),
        distanciaKm: 18.0,
        endereco: 'Estrada do Carabuçu, km 18',
      ),
    ];
  }

  // Navegação para a tela de cadastro
  Future<void> _abrirTelaCadastro() async {
    final int proximoId = _listaEntregas.isEmpty
        ? 1001
        : _listaEntregas.map((e) => e.idEntrega).reduce((a, b) => a > b ? a : b) + 1;

    final Entrega? novaEntrega = await Navigator.push<Entrega>(
      context,
      MaterialPageRoute(
        builder: (context) => CadastroEntregaScreen(proximoId: proximoId),
      ),
    );

    if (novaEntrega != null) {
      setState(() {
        _listaEntregas.add(novaEntrega);
      });
      await _salvarNoDispositivo();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Entrega #${novaEntrega.idEntrega} cadastrada e salva!')),
        );
      }
    }
  }

  Future<void> _removerEntrega(int index) async {
    setState(() {
      _listaEntregas.removeAt(index);
    });
    await _salvarNoDispositivo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Distribuidora de Bebidas - E2'),
        backgroundColor: Colors.amber.shade800,
        foregroundColor: Colors.white,
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _listaEntregas.isEmpty
              ? const Center(child: Text('Nenhuma entrega cadastrada. Clique no + para adicionar.'))
              : ListView.builder(
                  itemCount: _listaEntregas.length,
                  itemBuilder: (context, index) {
                    final entrega = _listaEntregas[index];
                    final valorFrete = entrega.custo().toStringAsFixed(2);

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
                        title: Text(
                          '#${entrega.idEntrega} - ${entrega.cliente.nome}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'Modalidade: ${entrega.tipoModalidade}\n'
                          'Custo: R\$ $valorFrete | CPF: ${entrega.cliente.cpf}',
                        ),
                        isThreeLine: true,
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          tooltip: 'Excluir entrega',
                          onPressed: () => _removerEntrega(index),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirTelaCadastro,
        backgroundColor: Colors.amber.shade800,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nova Entrega'),
      ),
    );
  }
}