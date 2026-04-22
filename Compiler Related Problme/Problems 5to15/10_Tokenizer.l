%{
#include <stdio.h>
int ops = 0, nums = 0, ids = 0;
%}

%%
[+\-*/%=] { 
    ops++; 
    printf("Operator: %s\n", yytext); 
}
[0-9]+ { 
    nums++; 
    printf("Number: %s\n", yytext); 
}
[a-zA-Z_][a-zA-Z0-9_]* { 
    ids++; 
    printf("Identifier: %s\n", yytext); 
}
[(){}[\],;.] { printf("Delimiter: %s\n", yytext); }
[ \t\n]+ { }
. { }
%%

int main() {
    printf("Tokenizing input:\n");
    yylex();
    printf("\nOperators: %d, Numbers: %d, Identifiers: %d\n", ops, nums, ids);
    return 0;
}

int yywrap() {
    return 1;
}
