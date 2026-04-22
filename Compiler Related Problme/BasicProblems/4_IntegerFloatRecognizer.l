%{
#include <stdio.h>
int integers = 0, floats = 0;
%}

%%
[0-9]+\.[0-9]+ { 
    floats++; 
    printf("Float: %s\n", yytext); 
}
[0-9]+ { 
    integers++; 
    printf("Integer: %s\n", yytext); 
}
[ \t\n]+ { }
. { }
%%

int main() {
    printf("Integer vs Float Recognizer:\n");
    yylex();
    printf("\nIntegers: %d, Floats: %d\n", integers, floats);
    return 0;
}

int yywrap() {
    return 1;
}
