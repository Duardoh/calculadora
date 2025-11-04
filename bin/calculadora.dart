import 'dart:io';

void main() {
  double numeroUm = 0;
  double numeroDois = 0;
  String operacaoUsuario = "";
  String? entrada = "";
  //Declaração de uma lista
  List<String> operacoes = <String>["+", "-", "*", "/"];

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

  void calcular() {
    //Quanto mais condições, ele consegue performar mais rápido e ainda tem a legibilidade
    switch (operacaoUsuario) {
      case "+":
        soma();
      case "-":
        subtracao();
      case "/":
        divisao();
      case "*":
        multiplicacao();
      //default:
        //print("Operação inválida");
      break;
    }
  }

  void getOperacao () {
    print("Digite uma operação ${operacoes.toString()}");
    entrada = stdin.readLineSync();
    if (entrada != null) {
      if (operacoes.contains(entrada)) {
        operacaoUsuario = entrada!;
      } else {
        print("Operação inválida");
        getOperacao(); //Recursão, usando a função dentro da função
      }
    }
  }

  // //Tem mais Performance porém menos Legibilidade
  // if (operacaoUsuario == "+") {
  //   soma();
  // } else if (operacaoUsuario == "-") {
  //   subtracao();
  // } else if (operacaoUsuario == "/") {
  //   divisao();
  // } else if (operacaoUsuario == "*") {
  //   multiplicacao();
  // } else {
  //   print("Operação inválida");
  // }


  print("Digite o primeiro número:");
  //STRING? = é uma string que pode vir nula
  //stdin.readLineSync()!; a exclamação (!) garante que os valores não vão vir nulos, como já tem a validação de null, não é necessário
  entrada = stdin.readLineSync(); 
  if (entrada != null) {    //OU if (valor.isNotEmpty)
    if (entrada != "") {
    numeroUm = double.parse(entrada!);
    }
  }

  getOperacao();

  print("Digite o segundo número:");
  entrada = stdin.readLineSync();
  if (entrada != null) {
    if (entrada != "") {
    numeroDois = double.parse(entrada!);
    }
  }

  print("O resultado é:");
  calcular();
}


/*
PRIMEIRO EXERCICIO
  print("Digite o número de horas trabalhadas:");
  double horasTrabalhadas = double.parse(stdin.readLineSync()!);
  double valorPorHora = 50;
  double salarioBruto = horasTrabalhadas * valorPorHora;
  double salarioLiquido = salarioBruto * 0.95;
  print("O salário liquido é de R\$ $salarioLiquido");
*/

/*
SEGUNDO EXERCICIO
double saldo = 1000.0; // Saldo inicial em reais

void main() {
  print('Boas-vindas ao seu banco digital!');
  print('Seu saldo atual é de: R\$${saldo.toStringAsFixed(2)}');

  print('Digite o valor do Pix que deseja realizar:');
  double valorPix = double.parse(stdin.readLineSync()!);

  saldo -= valorPix;

  print('Pix realizado com sucesso!');
  print('Seu saldo atual é de: R\$${saldo.toStringAsFixed(2)}');

}
*/

/*
TERCEIRO EXERCICIO
import 'dart:io';

void main() {
  int pontosIniciais = 100;
  int pontosRetirados;

  print("Você tem $pontosIniciais pontos.");
  print("Quantos pontos você gostaria de resgatar?");
  pontosRetirados = int.parse(stdin.readLineSync()!);
  
  int pontosRestantes = pontosIniciais - pontosRetirados;

  print("Você resgatou $pontosRetirados pontos. Pontos restantes: $pontosRestantes.");
}
*/

/*
QUARTO EXERCICIO
void main() {
  print("Digite o valor da sua compra no mercado No Precinho para saber quando cupons você receberá.");
  double valorCompra = double.parse(stdin.readLineSync()!);
  int cuponsRecebidos;

  cuponsRecebidos = valorCompra ~/ 50; //faz uma divisão inteira e descarta os decimais
  print("Você receberá $cuponsRecebidos cupons.");

}
*/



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