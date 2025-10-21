int main(){
  for(int i = 0; i < 5; i++){
    if (i % 2 == 0){
      print("Par");
    } else {
      print("Impar");
    }
  }
  return 0;
}
void teste(){
  int i = 0;
  while(i < 5){
    print("hello");
    i = 1 + 1;
  }

  do{
    print("hello");
    i = i + 1;
  } while(i < 5);
}