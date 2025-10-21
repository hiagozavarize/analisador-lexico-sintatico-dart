
/* A Bison parser, made by GNU Bison 2.4.1.  */

/* Skeleton interface for Bison's Yacc-like parsers in C
   
      Copyright (C) 1984, 1989, 1990, 2000, 2001, 2002, 2003, 2004, 2005, 2006
   Free Software Foundation, Inc.
   
   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.
   
   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.
   
   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.
   
   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */


/* Tokens.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
   /* Put the tokens into the symbol table, so that GDB and other debuggers
      know about them.  */
   enum yytokentype {
     IDENTIFIER = 258,
     D_NUMBER = 259,
     INT_NUMBER = 260,
     STRING_LITERAL = 261,
     T_PLUS = 262,
     T_MINUS = 263,
     T_MUL = 264,
     T_DIV = 265,
     T_MOD = 266,
     T_INT_DIV = 267,
     T_ASSIGN = 268,
     T_NOT = 269,
     T_EQ = 270,
     T_NEQ = 271,
     T_LT = 272,
     T_GT = 273,
     T_LE = 274,
     T_GE = 275,
     T_AND = 276,
     T_OR = 277,
     T_SHL = 278,
     T_SHR = 279,
     T_USHR = 280,
     T_INC = 281,
     T_DEC = 282,
     T_ADD_ASSIGN = 283,
     T_SUB_ASSIGN = 284,
     T_MUL_ASSIGN = 285,
     T_DIV_ASSIGN = 286,
     T_SEMICOLON = 287,
     T_COMMA = 288,
     T_DOT = 289,
     T_COLON = 290,
     T_LPAREN = 291,
     T_RPAREN = 292,
     T_LBRACE = 293,
     T_RBRACE = 294,
     T_LBRACK = 295,
     T_RBRACK = 296,
     T_INT = 297,
     T_DOUBLE = 298,
     T_STRING = 299,
     T_BOOL = 300,
     T_VOID = 301,
     T_VAR = 302,
     T_CONST = 303,
     T_FINAL = 304,
     T_CLASS = 305,
     T_IF = 306,
     T_ELSE = 307,
     T_FOR = 308,
     T_WHILE = 309,
     T_DO = 310,
     T_RETURN = 311,
     T_BREAK = 312,
     T_CONTINUE = 313,
     T_SWITCH = 314,
     T_CASE = 315,
     T_DEFAULT = 316,
     T_TRY = 317,
     T_CATCH = 318,
     T_FINALLY = 319,
     T_PRINT = 320,
     T_READLINE = 321,
     T_TRUE = 322,
     T_FALSE = 323,
     T_NULL = 324,
     T_ABSTRACT = 325,
     T_AS = 326,
     T_ASSERT = 327,
     T_ASYNC = 328,
     T_AWAIT = 329,
     T_BASE = 330,
     T_LIST = 331,
     T_MAP = 332,
     T_NEW = 333,
     T_THIS = 334,
     T_SUPER = 335,
     T_EXTENDS = 336,
     T_IMPLEMENTS = 337,
     T_GET = 338,
     T_SET = 339,
     T_STATIC = 340,
     T_LIBRARY = 341,
     T_IMPORT = 342,
     T_IS = 343,
     T_IN = 344,
     T_QMARK = 345,
     T_ARROW = 346,
     UPLUS = 347,
     UMINUS = 348,
     LOWER_THAN_ELSE = 349
   };
#endif



#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef union YYSTYPE
{

/* Line 1676 of yacc.c  */
#line 10 "sintax.y"

    char *str;
    double dval;
    int ival;



/* Line 1676 of yacc.c  */
#line 154 "sintax.tab.h"
} YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define yystype YYSTYPE /* obsolescent; will be withdrawn */
# define YYSTYPE_IS_DECLARED 1
#endif

extern YYSTYPE yylval;


