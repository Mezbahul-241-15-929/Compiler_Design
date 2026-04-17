%{
#include <stdio.h>
#include <stdlib.h>

/* prototypes to avoid implicit declaration warnings */
int yylex(void);
int yyerror(char *s);
%}

%token NUM

/* operator precedence and associativity */
%left '+' '-'
%left '*' '/'
%%

input:
    | input line
    ;

line:
    expr '\n' { printf("Result = %d\n", $1); }
    ;

expr:
    expr '+' expr { $$ = $1 + $3; }
  | expr '-' expr { $$ = $1 - $3; }
  | expr '*' expr { $$ = $1 * $3; }
  | expr '/' expr { $$ = $1 / $3; }
  | '(' expr ')'  { $$ = $2; }
  | NUM           { $$ = $1; }
  ;

%%

int main() {
    yyparse();
}

int yyerror(char *s) {
    printf("Error\n");
}
