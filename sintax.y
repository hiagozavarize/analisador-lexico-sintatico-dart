%{
    #include <stdio.h>
    #include <stdlib.h>

    void yyerror(const char *s);
    int yylex(void);
    extern int yylineno;
%}

%union {
    char *str;
    double dval;
    int ival;
}

%token <str> IDENTIFIER
%token <dval> D_NUMBER
%token <ival> INT_NUMBER
%token <str> STRING_LITERAL

%token T_PLUS T_MINUS T_MUL T_DIV T_MOD T_INT_DIV T_ASSIGN T_NOT
%token T_EQ T_NEQ T_LT T_GT T_LE T_GE T_AND T_OR T_SHL T_SHR T_USHR
%token T_INC T_DEC
%token T_ADD_ASSIGN T_SUB_ASSIGN T_MUL_ASSIGN T_DIV_ASSIGN

%token T_SEMICOLON T_COMMA T_DOT T_COLON
%token T_LPAREN T_RPAREN T_LBRACE T_RBRACE T_LBRACK T_RBRACK

%token T_INT T_DOUBLE T_STRING T_BOOL T_VOID T_VAR T_CONST T_FINAL
%token T_CLASS T_IF T_ELSE T_FOR T_WHILE T_DO T_RETURN T_BREAK T_CONTINUE
%token T_SWITCH T_CASE T_DEFAULT
%token T_TRY T_CATCH T_FINALLY
%token T_PRINT T_READLINE T_TRUE T_FALSE T_NULL
%token T_ABSTRACT T_AS T_ASSERT T_ASYNC T_AWAIT T_BASE 

%token T_LIST T_MAP T_NEW T_THIS T_SUPER T_EXTENDS T_IMPLEMENTS
%token T_GET T_SET T_STATIC T_LIBRARY T_IMPORT T_IS T_IN
%token T_QMARK T_ARROW

%right T_ASSIGN
%right T_QMARK T_COLON
%left T_OR
%left T_AND
%left T_EQ T_NEQ
%left T_LT T_GT T_LE T_GE T_IS T_AS
%left T_SHL T_SHR T_USHR
%left T_PLUS T_MINUS
%left T_MUL T_DIV T_MOD T_INT_DIV
%right T_NOT UMINUS UPLUS 
%left T_DOT T_LBRACK T_LPAREN
%right T_INC T_DEC

%nonassoc LOWER_THAN_ELSE
%nonassoc T_ELSE

%start program

%%

program
    : decl_list
    ;

decl_list
    : 
    | decl decl_list
    ;

decl
    : var_decl
    | func_decl
    | class_decl
    | loop_decl
    | array_decl
    | conditional_decl
    | stmt
    ;

var_decl
    : basic_type IDENTIFIER T_SEMICOLON
    | basic_type IDENTIFIER T_ASSIGN expr T_SEMICOLON
    | IDENTIFIER T_ASSIGN expr T_SEMICOLON
    | IDENTIFIER T_ASSIGN IDENTIFIER expr T_SEMICOLON
    | IDENTIFIER T_ADD_ASSIGN expr T_SEMICOLON
    | IDENTIFIER T_SUB_ASSIGN expr T_SEMICOLON
    | IDENTIFIER T_MUL_ASSIGN expr T_SEMICOLON
    | IDENTIFIER T_DIV_ASSIGN expr T_SEMICOLON
    | var_mod_with_type basic_type IDENTIFIER T_ASSIGN expr T_SEMICOLON
    | var_mod_with_type IDENTIFIER T_ASSIGN expr T_SEMICOLON 
    | var_mod_without_type IDENTIFIER T_ASSIGN expr T_SEMICOLON 
    | expr T_INC T_SEMICOLON
    | expr T_DEC T_SEMICOLON
    ;

var_mod_with_type
    : T_CONST
    | T_FINAL
    ;

var_mod_without_type
    : T_VAR
    ;

basic_type
    : T_INT
    | T_DOUBLE
    | T_BOOL
    | T_STRING
    ;

expr
    : INT_NUMBER
    | INT_NUMBER T_COMMA expr
    | D_NUMBER
    | IDENTIFIER
    | IDENTIFIER T_INC T_SEMICOLON
    | IDENTIFIER T_DEC T_SEMICOLON
    | STRING_LITERAL
    | STRING_LITERAL T_INC T_SEMICOLON
    | STRING_LITERAL T_DEC T_SEMICOLON
    | IDENTIFIER T_COMMA expr
    | T_TRUE
    | T_FALSE
    | expr T_PLUS expr
    | expr T_MINUS expr
    | expr T_MUL expr
    | expr T_DIV expr
    | expr T_MOD expr
    | expr T_INT_DIV expr
    | expr T_DOT IDENTIFIER
    | expr T_LBRACK expr T_RBRACK
    | expr T_EQ expr
    | expr T_NEQ expr
    | expr T_LE expr
    | expr T_GE expr
    | expr T_LT expr
    | expr T_GT expr
    | expr T_AND expr
    | expr T_OR expr
    | expr T_NOT expr
    | T_LPAREN expr T_RPAREN
    | array_decl_opt
    ;

func_decl
    : basic_type IDENTIFIER T_LPAREN param_list T_RPAREN T_LBRACE stmt_list T_RBRACE
    | return_type IDENTIFIER T_LPAREN param_list T_RPAREN T_LBRACE stmt_list T_RBRACE
    | basic_type IDENTIFIER T_LPAREN param_list T_RPAREN T_ARROW expr T_SEMICOLON
    ;

return_type
    : basic_type
    | T_VOID
    ;
param_list
    : 
    | basic_type IDENTIFIER param_list
    | basic_type IDENTIFIER T_QMARK param_list
    | T_COMMA param_list
    ;

stmt_list
    : 
    | stmt stmt_list
    ;

stmt
    : var_decl
    | loop_decl
    | func_decl
    | conditional_decl
    | array_decl
    | T_PRINT T_LPAREN expr T_RPAREN T_SEMICOLON
    | return_stmt
    ;

return_stmt
    : T_RETURN expr T_SEMICOLON
    ;

loop_decl
    : T_FOR T_LPAREN for_init T_SEMICOLON for_cond T_SEMICOLON for_iter T_RPAREN T_LBRACE stmt T_RBRACE
    | T_WHILE T_LPAREN expr T_RPAREN T_LBRACE stmt T_RBRACE
    | T_DO T_LBRACE stmt T_RBRACE T_WHILE T_LPAREN expr T_RPAREN T_SEMICOLON
    ;

for_init
    : basic_type IDENTIFIER T_ASSIGN expr
    | IDENTIFIER T_ASSIGN expr
    ;

for_cond
    : expr T_LT expr
    | expr T_GT expr
    | expr T_LE expr
    | expr T_GE expr
    ;

for_iter
    : IDENTIFIER T_INC
    | IDENTIFIER T_DEC
    ;

conditional_decl
    : T_IF T_LPAREN expr T_RPAREN T_LBRACE stmt T_RBRACE
    | T_IF T_LPAREN expr T_RPAREN T_LBRACE stmt T_RBRACE T_ELSE T_LBRACE stmt T_RBRACE
    | T_IF T_LPAREN expr T_RPAREN T_LBRACE stmt T_RBRACE T_ELSE T_IF T_LPAREN expr T_RPAREN T_LBRACE stmt T_RBRACE T_ELSE T_LBRACE stmt T_RBRACE
    ;
array_decl
    : var_mod_without_type IDENTIFIER T_ASSIGN T_LBRACK expr T_RBRACK T_SEMICOLON
    | var_mod_with_type IDENTIFIER T_ASSIGN T_LBRACK expr T_RBRACK T_SEMICOLON
    ;
array_decl_opt
    : 
    | T_COMMA expr
    ; 
class_decl
    : T_CLASS IDENTIFIER T_LBRACE stmt_list T_RBRACE
    ;
%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro de sintaxe na linha %d: %s\n", yylineno, s);
}

int main() {
    printf("Iniciando parser Dart...\n");
    if (yyparse() == 0) {
        printf("analise concluida com sucesso!\n");
        printf("Ronaldo\n");
    } else {
        printf("Falha no parse.\n");
    }
    return 0;
}