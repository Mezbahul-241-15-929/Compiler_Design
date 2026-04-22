%{
#include <stdio.h>
int emails = 0;
%}

%%
[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,} { 
    emails++; 
    printf("Valid Email: %s\n", yytext); 
}
[ \t\n]+ { }
. { }
%%

int main() {
    printf("Email Validation:\n");
    yylex();
    printf("\nTotal valid emails found: %d\n", emails);
    return 0;
}

int yywrap() {
    return 1;
}
