%{
#include <stdio.h>
int numbers = 0;
%}

%%
[0-9]+ { numbers++; printf("Number: %s\n", yytext); }
[\n] { }
[ \t]+ { }
. { }
%%

int main() {
    yylex();
    printf("Total numbers found: %d\n", numbers);
    return 0;
}

int yywrap() {
    return 1;
}
