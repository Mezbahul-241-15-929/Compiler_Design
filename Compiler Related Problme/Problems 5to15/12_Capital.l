%{
#include<stdio.h>
%}

%%
[A-Z]+[ \t\n]          { printf("%s\n", yytext); }
.|\n ;
%%

int main(){
    printf("Enter the string: ");
    yylex();
    return 0;
}

int yywrap(){
    return 1;
}
