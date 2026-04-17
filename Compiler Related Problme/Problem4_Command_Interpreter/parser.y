%{
#include <stdio.h>
#include <stdlib.h>

int var = 0;
int yylex(void);
int yyparse(void);
int yyerror(char *s);
%}

%token PRINT ADD SUB SET IF THEN EXIT NUM ID

%%

program:
    | program stmt
    ;

stmt:
    PRINT NUM { printf("%d\n", $2); }
  | ADD NUM NUM { printf("%d\n", $2 + $3); }
  | SUB NUM NUM { printf("%d\n", $2 - $3); }
  | SET NUM { var = $2; }
  | IF NUM NUM THEN PRINT NUM {
        if($2 == $3) printf("%d\n", $6);
    }
  | EXIT { exit(0); }
  ;

%%

int main() {
    yyparse();
}

int yyerror(char *s) {
    printf("Error\n");
}
