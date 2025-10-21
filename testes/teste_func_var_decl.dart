int teste(){
  int a = 1;
  int b = 2;
  a += 1;
  a *= 2;
  a -= 1;
  return a + b;
}

void main() {
  print("hello");
}

bool ehPar(int x) {
  return x % 2 == 0;
}

int calcula(int x, int y) {
  for(int i = 0; i < 5; i++) {
    if (i % 2 == 0) {
      print("Par");
    } else {
      print("Impar");
    }
  }
  int total;
  total = x + y * 2;
  return total;
}

int calcula2(int x, int y) => x + y * 2;

int a = 1;
String b = "Hello";
bool c = true;
bool d = false;
double e = 3.14; 

var f = 1;
var g = "Hello";
var h = true;
var i = false;
var j = 3.14;

const k = 1;
const l = "Hello";
const m = true;
const n = false;
const o = 3.14;

final p = 1;
final q = "Hello";
final r = true;
final s = false;
final t = 3.14;

const int u = 1;
const String v = "Hello";
const bool w = true;
const bool x = false;
const double y = 3.14;

final int z = 1;
final String aa = "Hello";
final bool ab = true;
final bool ac = false;
final double ad = 3.14;
