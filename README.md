# Sistema Logístico - Distribuidora de Bebidas

**Integrantes:** Antonio Rangel da Silva Manhães Motta e Henrique Teixeira Rodrigues  
**Curso:** Técnico em Informática Integrado ao Ensino Médio (3º TI) - IFF Campus Bom Jesus do Itabapoana  
**Disciplina:** Tecnologias para Desenvolvimento de Software II  

## Sobre o Projeto
Aplicativo desenvolvido em Flutter/Dart a partir da modelagem UML do 3º bimestre para controle de entregas de uma distribuidora de bebidas. Implementa herança polimórfica com a superclasse abstrata `Entrega` e suas subclasses `RotaUrbana`, `RotaRural` e `Retirada`, além das classes associadas `Cliente`, `Veiculo` e `Entregador`.

## Funcionalidades (E1 e E2)
- **Listagem Polimórfica:** Exibição dinâmica das entregas com cálculo automático de frete (`RotaUrbana` com taxa fixa, `RotaRural` por km rodado e `Retirada` sem taxa).
- **Cadastro e Navegação:** Formulário em segunda tela (`Navigator.push`) para cadastrar novas entregas e excluir registros existentes.
- **Persistência Local:** Armazenamento automático dos dados no dispositivo/navegador utilizando o pacote `shared_preferences` com serialização JSON.

## Como rodar o projeto
1. Clone este repositório.
2. No terminal, dentro da pasta do projeto, execute:
   `flutter pub get`
3. Inicie a aplicação no navegador Chrome com o comando:
   `flutter run -d chrome`

## Uso de Inteligência Artificial
Foi utilizada Inteligência Artificial como ferramenta de apoio para converter o diagrama de classes UML do 3º bimestre para Dart, estruturar a navegação entre telas, implementar a persistência com `shared_preferences` e revisar a sintaxe do código.
