// Arquivo de teste para o analisador sintático de Dart

/*
 * Este é um comentário em bloco
 * para testar múltiplas linhas.
 */

int global_var = 100;

// Função principal que inicia o programa
void main() {
    int i = 0;
    double pi = 3.14;
    var a = 1;
    final b = 2;

    for (i = 0; i < 5; i++) {
        if (i % 2 == 0) {
            print("Par");
        } else {
            print("Impar");
        }
    }

    while (a < b && global_var > 90) {
        a++;
    }
    
    int resultado = calcula(a, b);
    print(resultado);
}

// Outra função para testar declaração e retorno
int calcula(int x, int y) {
    int total;
    total = x + y * 2;
    return total;
}