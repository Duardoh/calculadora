import 'dart:io';

void main() {
  double numeroUm = double.parse(stdin.readLineSync()!); //a exclamação (!) garante que os valores não vão vir nulos
  double numeroDois = double.parse(stdin.readLineSync()!);

  void soma() {
    print(numeroUm + numeroDois);
  }
  void subtracao() {
    print(numeroUm - numeroDois);
  }
  void divisao() {
    print(numeroUm / numeroDois);
  }
  void multiplicacao() {
    print(numeroUm * numeroDois);
  }

  soma();
  subtracao();
  divisao();
  multiplicacao();
}


// // Variáveis primitivas
// int numeroInteiro = 10;
// double numeroDecimal = 3.14;
// String texto = "Este é um texto.";
// bool isAtivo = true;
// rune - um único caractere, como 'a', 'B' ou '3'

// // Variáveis compostas
// List<String> nomes = ["Ana", "João", "Maria"];
// Map<String, String> agenda = {"Ana": "1234-5678", "João": "9876-5432"}; //associa chaves unicas a valores
// Set<int> numerosUnicos = {1, 2, 3, 4, 3}; // O número 3 só aparece uma vez

// // Acessando valores
// print("Número inteiro: $numeroInteiro");
// print("Número decimal: $numeroDecimal");
// print("Texto: $texto");
// print("Ativo: $isAtivo");

// print("Primeiro nome da lista: ${nomes[0]}");
// print("Telefone da Ana: ${agenda['Ana']}");
// print("Números únicos no conjunto: $numerosUnicos");


//Null Safety segurança contra valores nulos

// String? nomeDoUsuario
// a variável nomeDoUsuario é declarada como String?. Isso significa que ela pode conter um texto ou ser nula.

// if (nomeDoUsuario != null) {
//   print('Olá, $nomeDoUsuario!');
// } else {
//   print('Erro: nome do usuário não encontrado.');
// }