// Funções auxiliares
// int sumArray(int arr) {
//   int s = 0;
//   for (var x in arr) {
//     s += x;
//   }
//   return s;
// }

int maxArray(List<int> arr) {
  int m = arr[0];
  for (int i = 1; i < arr.length; i++) {
    if (arr[i] > m) {
      m = arr[i];
    }
  }
  return m;
}

List<List<int>> fillMatrix(int rows, int cols, int base) {
  var m = List.generate(rows, (_) => List<int>.filled(cols, 0));
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      m[i][j] = base + i * cols + j;
    }
  }
  return m;
}

int sumMatrix(List<List<int>> m) {
  int s = 0;
  for (int i = 0; i < m.length; i++) {
    for (int j = 0; j < m[i].length; j++) {
      s += m[i][j];
    }
  }
  return s;
}

void main() {
  // Declarações e atribuições
  int x = 10;
  int y = 3;
  int z = (x * 2 + y) - (x ~/ y); // expressões aritméticas (divisão inteira com ~/)

  // Vetor (lista)
  List<int> v = List<int>.filled(6, 0);
  for (int i = 0; i < 6; i++) {    // laço de repetição (for)
    v[i] = i * 2 + 1;              // atribuições + expressão
  }

  // Condicional e comparações
  if (z >= 10) {
    z = z - 2;
  } else {
    z = z + 2;
  }

  // Chamadas de função
  int total = sumArray(v);
  int maior = maxArray(v);

  // Matriz (2x4)
  var m = fillMatrix(2, 4, 5);
  int somaM = sumMatrix(m);

  // Laço while
  int contador = 0;
  while (contador < 3) {
    z = z + contador;
    contador += 1;
  }

  // Comparações adicionais (boolean)
  bool ok = (total > 0) && (maior >= v[0]) && (somaM >= 0);
  if (!ok) {
    z = 0;
  }
}
