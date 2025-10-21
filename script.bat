@echo off
bison -d sintax.y
flex dart_lexer.l
gcc -o sintax.exe sintax.tab.c lex.yy.c
sintax.exe < ./testes/teste_func_decl.dart
pause