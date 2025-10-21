// Função com erro único na assinatura (parêntese faltando)

int soma(int a, int b) {  // ERRO: faltou o parêntese de fechamento ')'
  return a + b;
}

void main() {
  // v = [1, 2, 3]
  var v = [1, 2, 3];
  int s = 0;
  for (int i = 0; i < v.length; i++) {
    s = soma(s, v[i]);
  }

  // m 2x2: m[i][j] = i + j
  // var m = List.generate(2, (_) => List<int>.filled(2, 0));
  for (int i = 0; i < 2; i++) {
    for (int j = 0; j < 2; j++) {
      // m[i][j] = i + j;
    }
  }

  int z = 5;
  if (s >= 3) {
    z = z - 1;
  } else {
    z = z + 1;
  }
}
