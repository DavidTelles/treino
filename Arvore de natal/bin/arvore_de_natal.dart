import 'dart:io';

void main() {
  stdout.write('Digite a altura da árvore de Natal: ');
  String? alturaInt = stdin.readLineSync();
  int? a = int.tryParse(alturaInt ?? '');
  int qtdAsteristico = 1 + (a! * 2);

  for (var j = 0; j < a; j++) {
    print(' ' * ((qtdAsteristico - (j * 2 + 1)) ~/ 2) + '*' * (j * 2 + 1));
  }
}
