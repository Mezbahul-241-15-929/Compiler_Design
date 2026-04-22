%{
#include <stdio.h>
int strings = 0;
%}

%%
\"([^\"\\]|\\.)*\" { 
    strings++; 
    printf("String: %s\n", yytext); 
}
[a-zA-Z_][a-zA-Z0-9_]* { 
    printf("Identifier: %s\n", yytext); 
}
[ \t\n]+ { }
. { printf("Other: %s\n", yytext); }
%%

int main() {
    printf("Recognizing strings:\n");
    yylex();
    printf("\nTotal strings found: %d\n", strings);
    return 0;
}

int yywrap() {
    return 1;
}
