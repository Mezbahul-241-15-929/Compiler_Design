%{
#include <stdio.h>
int vowels = 0, consonants = 0;
%}

%%
[aeiouAEIOU] { vowels++; printf("Vowel: %c\n", yytext[0]); }
[a-zA-Z] { consonants++; printf("Consonant: %c\n", yytext[0]); }
[ \t\n]+ { }
. { }
%%

int main() {
    printf("Analyzing vowels and consonants:\n");
    yylex();
    printf("\nVowels: %d, Consonants: %d\n", vowels, consonants);
    return 0;
}

int yywrap() {
    return 1;
}
