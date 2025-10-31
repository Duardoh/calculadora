import 'dart:io';

void main() {
  var numeroUm = stdin.readLineSync();
  var numeroDois = stdin.readLineSync();
  print(numeroUm! + numeroDois!);  //garantindo que os valores não vão vir nulos
}

//Null Safety segurança contra valores nulos