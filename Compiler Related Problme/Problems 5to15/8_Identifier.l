%{
#include <stdio.h>
int keywords = 0, identifiers = 0;
%}

%%
(if|else|while|for|int|float|return|void) { 
    keywords++; 
    printf("Keyword: %s\n", yytext); 
}
[a-zA-Z_][a-zA-Z0-9_]* { 
    identifiers++; 
    printf("Identifier: %s\n", yytext); 
}
[0-9]+ { printf("Number: %s\n", yytext); }
[ \t\n]+ { }
. { }
%%

int main() {
    yylex();
    printf("\nKeywords: %d, Identifiers: %d\n", keywords, identifiers);
    return 0;
}

int yywrap() {
    return 1;
}
