%{
#include <stdio.h>
int yylex();
void yyerror(const char *s);
%}

%token IF ELSE WHILE INT RETURN ID

%%

program:
    program token
    |
    ;

token:
    IF     { printf("Keyword: if\n"); }
  | ELSE   { printf("Keyword: else\n"); }
  | WHILE  { printf("Keyword: while\n"); }
  | INT    { printf("Keyword: int\n"); }
  | RETURN { printf("Keyword: return\n"); }
  | ID     { printf("Identifier\n"); }
  ;

%%

int main() {
    yyparse();
    return 0;
}

void yyerror(const char *s) {
    printf("Error\n");
}
