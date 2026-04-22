%{
#include <stdio.h>
int lines = 0, words = 0, chars = 0;
%}

%%
\n { lines++; chars++; }
[a-zA-Z]+ { words++; chars += yyleng; }
[ \t]+ { chars += yyleng; }
. { chars++; }
%%

int main() {
    yylex();
    printf("Lines: %d, Words: %d, Characters: %d\n", lines, words, chars);
    return 0;
}

int yywrap() {
    return 1;
}
