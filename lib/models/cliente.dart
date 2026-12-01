class Cliente {
  final String nome;
  final String cpf;
  final String endereco;

  Cliente({
    required this.nome,
    required this.cpf,
    required this.endereco,
  });

  Map<String, dynamic> toMap() => {
        'nome': nome,
        'cpf': cpf,
        'endereco': endereco,
      };

  factory Cliente.fromMap(Map<String, dynamic> map) => Cliente(
        nome: map['nome'],
        cpf: map['cpf'],
        endereco: map['endereco'],
      );
}