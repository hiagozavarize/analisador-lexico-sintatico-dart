%{
    #include "sintax.tab.h"
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>

int yylineno = 1;
%}

DIGIT [0-9]
LETTER [a-zA-Z_]
IDENTIFIER {LETTER}({LETTER}|{DIGIT})*

%%

[ \t]+                       { /* ignora espaços */ }
\n                           { yylineno++; }

"//".*                       { /* ignora comentário de linha */ }
"/*"([^*]|(\*+[^*/]))*\*+"/" { /* ignora comentário de bloco */ }

\"([^\"]|\\\")*\"            { yylval.str = strdup(yytext); return STRING_LITERAL; }

"int"                        { return T_INT; }
"double"                     { return T_DOUBLE; }
"String"                     { return T_STRING; }
"bool"                       { return T_BOOL; }
"void"                       { return T_VOID; }

"var"                        { return T_VAR; }
"const"                      { return T_CONST; }
"final"                      { return T_FINAL; }

"if"                         { return T_IF; }
"else"                       { return T_ELSE; }
"for"                        { return T_FOR; }
"while"                      { return T_WHILE; }
"do"                         { return T_DO; }
"switch"                     { return T_SWITCH; }
"case"                       { return T_CASE; }
"default"                    { return T_DEFAULT; }
"break"                      { return T_BREAK; }
"continue"                   { return T_CONTINUE; }
"return"                     { return T_RETURN; }

"try"                        { return T_TRY; }
"catch"                      { return T_CATCH; }
"finally"                    { return T_FINALLY; }

"class"                      { return T_CLASS; }
"extends"                    { return T_EXTENDS; }
"implements"                 { return T_IMPLEMENTS; }
"abstract"                   { return T_ABSTRACT; }
"static"                     { return T_STATIC; }
"this"                       { return T_THIS; }
"super"                      { return T_SUPER; }
"new"                        { return T_NEW; }

"get"                        { return T_GET; }
"set"                        { return T_SET; }

"async"                      { return T_ASYNC; }
"await"                      { return T_AWAIT; }

"library"                    { return T_LIBRARY; }
"import"                     { return T_IMPORT; }
"as"                         { return T_AS; }
"is"                         { return T_IS; }
"in"                         { return T_IN; }
"assert"                     { return T_ASSERT; }
"base"                       { return T_BASE; }

"List"                       { return T_LIST; }
"Map"                        { return T_MAP; }

"true"                       { return T_TRUE; }
"false"                      { return T_FALSE; }
"null"                       { return T_NULL; }

"print"                      { return T_PRINT; }
"readLine"                   { return T_READLINE; }

"++"                         { return T_INC; }
"--"                         { return T_DEC; }

"+"                          { return T_PLUS; }
"-"                          { return T_MINUS; }
"*"                          { return T_MUL; }
"/"                          { return T_DIV; }
"%"                          { return T_MOD; }
"~/"                         { return T_INT_DIV; }

"=="                         { return T_EQ; }
"!="                         { return T_NEQ; }
"<="                         { return T_LE; }
">="                         { return T_GE; }
"<"                          { return T_LT; }
">"                          { return T_GT; }
"+="                         { return T_ADD_ASSIGN; }
"-="                         { return T_SUB_ASSIGN; }
"*="                         { return T_MUL_ASSIGN; }
"/="                         { return T_DIV_ASSIGN; }


"&&"                         { return T_AND; }
"||"                         { return T_OR; }
"!"                          { return T_NOT; }


"<<"                         { return T_SHL; }
">>"                         { return T_SHR; }
">>>"                        { return T_USHR; }


"="                          { return T_ASSIGN; }


";"                          { return T_SEMICOLON; }
","                          { return T_COMMA; }
"."                          { return T_DOT; }
":"                          { return T_COLON; }
"?"                          { return T_QMARK; }
"=>"                         { return T_ARROW; }


"("                          { return T_LPAREN; }
")"                          { return T_RPAREN; }
"{"                          { return T_LBRACE; }
"}"                          { return T_RBRACE; }
"["                          { return T_LBRACK; }
"]"                          { return T_RBRACK; }


{IDENTIFIER}                 { yylval.str = strdup(yytext); return IDENTIFIER; }

{DIGIT}+                     { yylval.ival = atoi(yytext); return INT_NUMBER; }
{DIGIT}+\.{DIGIT}+           { yylval.dval = atof(yytext); return D_NUMBER; }

.                            { fprintf(stderr, "Caractere inesperado '%s' na linha %d\n", yytext, yylineno); }

%%

int yywrap(void) { 
    return 1; 
}