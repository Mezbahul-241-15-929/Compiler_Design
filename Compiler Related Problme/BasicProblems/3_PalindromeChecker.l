%{
#include <stdio.h>
#include <string.h>

int isPalindrome(char *str) {
    int len = strlen(str);
    for (int i = 0; i < len / 2; i++) {
        if (str[i] != str[len - 1 - i]) {
            return 0;
        }
    }
    return 1;
}
%}

%%
[a-zA-Z]+ { 
    if (isPalindrome(yytext)) {
        printf("Palindrome: %s\n", yytext);
    } else {
        printf("Not palindrome: %s\n", yytext);
    }
}
[ \t\n]+ { }
. { }
%%

int main() {
    printf("Palindrome Checker:\n");
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
