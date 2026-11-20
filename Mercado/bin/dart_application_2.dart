import 'dart:io';
void main() {
  var linhaPersonagem = 0;
  var colunaPersonagem = 3;
  var frutasRemovidas = [];

  var macas = 0;
  var pao = 0;
  var refrigerante = 0;
  var carne = 0;
  var banana = 0;
  // var cordenadas = [linhaPersonagem, colunaPersonagem];
  List<List<int>> mapa = [
    [22, 22, 00, 00, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22, 00, 00, 22, 22, 22, 22, 22, 22, 22, 22, 22, 00, 00, 22],
    [22, 00, 22, 00, 011, 22, 00, 021, 22, 00, 031, 22, 00, 041, 22, 00, 22, 00, 00, 051, 00, 00, 00, 052, 00, 00, 00, 053, 00, 00, 00, 99],
    [22, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 22, 00, 00, 00, 00, 054, 00, 00, 00, 055, 00, 00, 00, 00, 00, 99],
    [22, 00, 22, 012, 00, 22, 0221, 00, 22, 032, 00, 22, 042, 00, 22, 00, 22, 00, 00, 22, 22, 22, 22, 22, 22, 22, 22, 22, 00, 00, 00, 99],
    [22, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 22, 00, 00, 056, 00, 00, 00, 057, 00, 00, 00, 058, 00, 00, 22],
    [22, 00, 22, 00, 013, 22, 00, 023, 22, 00, 033, 22, 00, 043, 22, 00, 22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22],
  ];

  for(var j = 0; j < mapa.length; j++) {
    var linha = [];
    for(var k = 0; k < mapa[j].length; k++){
      if(j == linhaPersonagem && k == colunaPersonagem) {
        linha.add('🧑');
      }

      if(mapa[j][k] == 22) {
        linha.add('🟦');
      } else if (mapa[j][k] == 0) {
        linha.add('⬜');
      } else if (mapa[j][k] == 011 || mapa[j][k] == 012 || mapa[j][k] == 013) {
        linha.add('🍎');
      } else if (mapa[j][k] == 021 || mapa[j][k] == 0221 || mapa[j][k] == 023) {
        linha.add('🥖');
      } else if (mapa[j][k] == 031 || mapa[j][k] == 032 || mapa[j][k] == 033) {
        linha.add('🥤');
      } else if (mapa[j][k] == 041 || mapa[j][k] == 042 || mapa[j][k] == 043) {
        linha.add('🥩');
      } else if (mapa[j][k] == 051 || mapa[j][k] == 052 || mapa[j][k] == 053 || mapa[j][k] == 054 || mapa[j][k] == 055 || mapa[j][k] == 056 || mapa[j][k] == 057 || mapa[j][k] == 058) {
        linha.add('🍌');
      } else {
        linha.add('⬜');
      }
    }
    print(linha.join(''));
  }

  while(true) {
    String? comando = stdin.readLineSync();

    if (comando!.toLowerCase() == 'w') {
      linhaPersonagem--;
      if(mapa[linhaPersonagem][colunaPersonagem] == 00) {
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 011 || mapa[linhaPersonagem][colunaPersonagem] == 012 || mapa[linhaPersonagem][colunaPersonagem] == 013) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Maçã!');
          macas++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 021 || mapa[linhaPersonagem][colunaPersonagem] == 0221 || mapa[linhaPersonagem][colunaPersonagem] == 023) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Pão!');
          pao++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 031 || mapa[linhaPersonagem][colunaPersonagem] == 032 || mapa[linhaPersonagem][colunaPersonagem] == 033) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Refri!');
          refrigerante++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 041 || mapa[linhaPersonagem][colunaPersonagem] == 042 || mapa[linhaPersonagem][colunaPersonagem] == 043) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Carne!');
          carne++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 051 || mapa[linhaPersonagem][colunaPersonagem] == 052 || mapa[linhaPersonagem][colunaPersonagem] == 053 || mapa[linhaPersonagem][colunaPersonagem] == 054 || mapa[linhaPersonagem][colunaPersonagem] == 055 || mapa[linhaPersonagem][colunaPersonagem] == 056 || mapa[linhaPersonagem][colunaPersonagem] == 057 || mapa[linhaPersonagem][colunaPersonagem] == 058) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {  
          print('Você coletou uma Banana!');
          banana++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else {
        print('Você não pode andar nessa região!');
        linhaPersonagem++;
      }
    } else if (comando.toLowerCase() == 'a') {
      colunaPersonagem--;
      if(mapa[linhaPersonagem][colunaPersonagem] == 00) {
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 011 || mapa[linhaPersonagem][colunaPersonagem] == 012 || mapa[linhaPersonagem][colunaPersonagem] == 013) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Maçã!');
          macas++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 021 || mapa[linhaPersonagem][colunaPersonagem] == 0221 || mapa[linhaPersonagem][colunaPersonagem] == 023) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Pão!');
          pao++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 031 || mapa[linhaPersonagem][colunaPersonagem] == 032 || mapa[linhaPersonagem][colunaPersonagem] == 033) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Refri!');
          refrigerante++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 041 || mapa[linhaPersonagem][colunaPersonagem] == 042 || mapa[linhaPersonagem][colunaPersonagem] == 043) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Carne!');
          carne++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 051 || mapa[linhaPersonagem][colunaPersonagem] == 052 || mapa[linhaPersonagem][colunaPersonagem] == 053 || mapa[linhaPersonagem][colunaPersonagem] == 054 || mapa[linhaPersonagem][colunaPersonagem] == 055 || mapa[linhaPersonagem][colunaPersonagem] == 056 || mapa[linhaPersonagem][colunaPersonagem] == 057 || mapa[linhaPersonagem][colunaPersonagem] == 058) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {  
          print('Você coletou uma Banana!');
          banana++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else {
        print('Você não pode andar nessa região!');
        colunaPersonagem++;
      }
    } else if(comando.toLowerCase() == 's') {
      linhaPersonagem++;
      if(mapa[linhaPersonagem][colunaPersonagem] == 00) {
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 011 || mapa[linhaPersonagem][colunaPersonagem] == 012 || mapa[linhaPersonagem][colunaPersonagem] == 013) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Maçã!');
          macas++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 021 || mapa[linhaPersonagem][colunaPersonagem] == 0221 || mapa[linhaPersonagem][colunaPersonagem] == 023) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Pão!');
          pao++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 031 || mapa[linhaPersonagem][colunaPersonagem] == 032 || mapa[linhaPersonagem][colunaPersonagem] == 033) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Refri!');
          refrigerante++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 041 || mapa[linhaPersonagem][colunaPersonagem] == 042 || mapa[linhaPersonagem][colunaPersonagem] == 043) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Carne!');
          carne++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 051 || mapa[linhaPersonagem][colunaPersonagem] == 052 || mapa[linhaPersonagem][colunaPersonagem] == 053 || mapa[linhaPersonagem][colunaPersonagem] == 054 || mapa[linhaPersonagem][colunaPersonagem] == 055 || mapa[linhaPersonagem][colunaPersonagem] == 056 || mapa[linhaPersonagem][colunaPersonagem] == 057 || mapa[linhaPersonagem][colunaPersonagem] == 058) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {  
          print('Você coletou uma Banana!');
          banana++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else {
        print('Você não pode andar nessa região!');
        linhaPersonagem--;
      }
    } else if (comando.toLowerCase() == 'd') {
      colunaPersonagem++;
      if(mapa[linhaPersonagem][colunaPersonagem] == 00) {
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 011 || mapa[linhaPersonagem][colunaPersonagem] == 012 || mapa[linhaPersonagem][colunaPersonagem] == 013) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Maçã!');
          macas++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 021 || mapa[linhaPersonagem][colunaPersonagem] == 0221 || mapa[linhaPersonagem][colunaPersonagem] == 023) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Pão!');
          pao++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 031 || mapa[linhaPersonagem][colunaPersonagem] == 032 || mapa[linhaPersonagem][colunaPersonagem] == 033) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou um Refri!');
          refrigerante++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 041 || mapa[linhaPersonagem][colunaPersonagem] == 042 || mapa[linhaPersonagem][colunaPersonagem] == 043) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {
          print('Você coletou uma Carne!');
          carne++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 051 || mapa[linhaPersonagem][colunaPersonagem] == 052 || mapa[linhaPersonagem][colunaPersonagem] == 053 || mapa[linhaPersonagem][colunaPersonagem] == 054 || mapa[linhaPersonagem][colunaPersonagem] == 055 || mapa[linhaPersonagem][colunaPersonagem] == 056 || mapa[linhaPersonagem][colunaPersonagem] == 057 || mapa[linhaPersonagem][colunaPersonagem] == 058) {
        if (!frutasRemovidas.contains(mapa[linhaPersonagem][colunaPersonagem])) {  
          print('Você coletou uma Banana!');
          banana++;
          frutasRemovidas.add(mapa[linhaPersonagem][colunaPersonagem]);
        }
        drawMap(linhaPersonagem, colunaPersonagem, frutasRemovidas);
      } else if (mapa[linhaPersonagem][colunaPersonagem] == 99) {
        print('Aqui estão seus itens coletados:');
        print('Você coletou ${macas} Maçãs!');
        print('Você coletou ${pao} Pães!');
        print('Você coletou ${refrigerante} Refrigerantes!');
        print('Você coletou ${carne} Carnes!');
        print('Você coletou ${banana} Bananas!');
        print('Preço a pargar: ${(macas * 9) + (pao * 13) + (refrigerante * 12) + (carne * 120) + (banana * 4)}');
        break;
      } else {
        print('Você não pode andar nessa região!');
        colunaPersonagem--;
      }
    } else if(comando.toLowerCase() == '/') {
      break;
    } else {
      print('Porfavor digite W, A, S ou D!');
    }
  }

}

void drawMap(int linha, int coluna, List removidas) {
  stdout.write('\x1B[2J\x1B[H');

 List<List<int>> mapa = [
    [22, 22, 00, 00, 00, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22, 00, 00, 22, 22, 22, 22, 22, 22, 22, 22, 22, 00, 00, 22],
    [22, 00, 22, 00, 011, 22, 00, 021, 22, 00, 031, 22, 00, 041, 22, 00, 22, 00, 00, 051, 00, 00, 00, 052, 00, 00, 00, 053, 00, 00, 00, 99],
    [22, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 22, 00, 00, 00, 00, 054, 00, 00, 00, 055, 00, 00, 00, 00, 00, 99],
    [22, 00, 22, 012, 00, 22, 0221, 00, 22, 032, 00, 22, 042, 00, 22, 00, 22, 00, 00, 22, 22, 22, 22, 22, 22, 22, 22, 22, 00, 00, 00, 99],
    [22, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 00, 22, 00, 22, 00, 00, 056, 00, 00, 00, 057, 00, 00, 00, 058, 00, 00, 22],
    [22, 00, 22, 00, 013, 22, 00, 023, 22, 00, 033, 22, 00, 043, 22, 00, 22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 00, 22],
    [22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22],
  ];

  for(var j = 0; j < mapa.length; j++) {
    var novaLinha = [];
    for(var k = 0; k < mapa[j].length; k++){
      if(j == linha && k == coluna) {
        novaLinha.add('🧑');
      } else if(mapa[j][k] == 22) {
        novaLinha.add('🟦');
      } else if (mapa[j][k] == 0) {
        novaLinha.add('⬜');
      } else if (mapa[j][k] == 011 || mapa[j][k] == 012 || mapa[j][k] == 013) {
        if(removidas.contains(mapa[j][k])) {
          novaLinha.add('⬜');
        } else {
          novaLinha.add('🍎');
        }
      } else if (mapa[j][k] == 021 || mapa[j][k] == 0221 || mapa[j][k] == 023) {
        if(removidas.contains(mapa[j][k])) {
          novaLinha.add('⬜');
        } else {
          novaLinha.add('🥖');
        }
      } else if (mapa[j][k] == 031 || mapa[j][k] == 032 || mapa[j][k] == 033) {
        if(removidas.contains(mapa[j][k])) {
          novaLinha.add('⬜');
        } else {
          novaLinha.add('🥤');
        }
      } else if (mapa[j][k] == 041 || mapa[j][k] == 042 || mapa[j][k] == 043) {
        if(removidas.contains(mapa[j][k])) {
          novaLinha.add('⬜');
        } else {
          novaLinha.add('🥩');
        }
      } else if (mapa[j][k] == 051 || mapa[j][k] == 052 || mapa[j][k] == 053 || mapa[j][k] == 054 || mapa[j][k] == 055 || mapa[j][k] == 056 || mapa[j][k] == 057 || mapa[j][k] == 058) {
        if(removidas.contains(mapa[j][k])) {
          novaLinha.add('⬜');
        } else {
          novaLinha.add('🍌');
        }
      } else {
        novaLinha.add('⬜');
      }
    }
    print(novaLinha.join(''));
  }
}