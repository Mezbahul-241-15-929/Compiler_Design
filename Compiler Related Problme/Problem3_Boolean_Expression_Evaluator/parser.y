%{
#include <stdio.h>

int yylex();
int yyerror(char *s);
%}

%token BOOL AND OR NOT

%left OR
%left AND
%right NOT

%%

input:
    | input expr '\n' { printf("Result = %d\n", $2); }
    ;

expr:
    expr AND expr { $$ = $1 && $3; }
  | expr OR expr  { $$ = $1 || $3; }
  | NOT expr      { $$ = !$2; }
  | '(' expr ')'  { $$ = $2; }
  | BOOL          { $$ = $1; }
  ;

%%

int main() {
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error\n");
}
