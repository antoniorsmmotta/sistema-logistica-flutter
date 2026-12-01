import 'package:flutter/material.dart';
import '../models/cliente.dart';
import '../models/entrega.dart';
import '../models/rota_urbana.dart';
import '../models/rota_rural.dart';
import '../models/retirada.dart';

class CadastroEntregaScreen extends StatefulWidget {
  final int proximoId;

  const CadastroEntregaScreen({super.key, required this.proximoId});

  @override
  State<CadastroEntregaScreen> createState() => _CadastroEntregaScreenState();
}

class _CadastroEntregaScreenState extends State<CadastroEntregaScreen> {
  final _formKey = GlobalKey<FormState>();

  String _modalidadeSelecionada = 'urbana';
  final _nomeClienteController = TextEditingController();
  final _cpfClienteController = TextEditingController();
  final _enderecoController = TextEditingController();

  // Campos específicos por modalidade
  final _bairroController = TextEditingController();
  final _taxaFixaController = TextEditingController(text: '15.0');
  final _distanciaKmController = TextEditingController(text: '10.0');
  final _codigoAuthController = TextEditingController(text: 'RET-999');

  @override
  void dispose() {
    _nomeClienteController.dispose();
    _cpfClienteController.dispose();
    _enderecoController.dispose();
    _bairroController.dispose();
    _taxaFixaController.dispose();
    _distanciaKmController.dispose();
    _codigoAuthController.dispose();
    super.dispose();
  }

  void _salvarEntrega() {
    if (!_formKey.currentState!.validate()) return;

    final cliente = Cliente(
      nome: _nomeClienteController.text.trim(),
      cpf: _cpfClienteController.text.trim(),
      endereco: _enderecoController.text.trim(),
    );

    late Entrega novaEntrega;

    if (_modalidadeSelecionada == 'urbana') {
      novaEntrega = RotaUrbana(
        idEntrega: widget.proximoId,
        dataPrevista: DateTime.now(),
        cliente: cliente,
        bairro: _bairroController.text.trim(),
        endereco: cliente.endereco,
        taxaFixa: double.tryParse(_taxaFixaController.text.replaceAll(',', '.')) ?? 15.0,
      );
    } else if (_modalidadeSelecionada == 'rural') {
      novaEntrega = RotaRural(
        idEntrega: widget.proximoId,
        dataPrevista: DateTime.now(),
        cliente: cliente,
        distanciaKm: double.tryParse(_distanciaKmController.text.replaceAll(',', '.')) ?? 5.0,
        endereco: cliente.endereco,
      );
    } else {
      novaEntrega = Retirada(
        idEntrega: widget.proximoId,
        dataPrevista: DateTime.now(),
        cliente: cliente,
        codigoAutorizacao: _codigoAuthController.text.trim(),
        horarioPrevisto: DateTime.now().add(const Duration(hours: 2)),
        status: 'Aguardando Cliente',
      );
    }

    // Retorna o objeto criado para a tela anterior (Navegação)
    Navigator.pop(context, novaEntrega);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nova Entrega #${widget.proximoId}'),
        backgroundColor: Colors.amber.shade800,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                value: _modalidadeSelecionada,
                decoration: const InputDecoration(
                  labelText: 'Modalidade de Entrega',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'urbana', child: Text('Rota Urbana')),
                  DropdownMenuItem(value: 'rural', child: Text('Rota Rural')),
                  DropdownMenuItem(value: 'retirada', child: Text('Retirada no Depósito')),
                ],
                onChanged: (valor) {
                  setState(() {
                    _modalidadeSelecionada = valor!;
                  });
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nomeClienteController,
                decoration: const InputDecoration(
                  labelText: 'Nome do Cliente / Estabelecimento',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Informe o nome do cliente' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cpfClienteController,
                decoration: const InputDecoration(
                  labelText: 'CPF / CNPJ',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Informe o CPF' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _enderecoController,
                decoration: const InputDecoration(
                  labelText: 'Endereço',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Informe o endereço' : null,
              ),
              const SizedBox(height: 12),

              // Campos específicos conforme a modalidade escolhida
              if (_modalidadeSelecionada == 'urbana') ...[
                TextFormField(
                  controller: _bairroController,
                  decoration: const InputDecoration(
                    labelText: 'Bairro',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.isEmpty) ? 'Informe o bairro' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _taxaFixaController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Taxa Fixa (R\$)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ] else if (_modalidadeSelecionada == 'rural') ...[
                TextFormField(
                  controller: _distanciaKmController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Distância (km) - R\$ 3,50/km',
                    border: OutlineInputBorder(),
                  ),
                ),
              ] else ...[
                TextFormField(
                  controller: _codigoAuthController,
                  decoration: const InputDecoration(
                    labelText: 'Código de Autorização',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],

              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _salvarEntrega,
                icon: const Icon(Icons.save),
                label: const Text('Cadastrar Entrega'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade800,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}