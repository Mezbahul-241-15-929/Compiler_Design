%{
#include <stdio.h>
#include <stdlib.h>
#include <limits.h>

#define MAX_NUMBERS 100
int arr[MAX_NUMBERS];
int count = 0;

int compare(const void *a, const void *b) {
    return (*(int *)b - *(int *)a);
}
%}

%%
[0-9]+ { 
    if (count < MAX_NUMBERS) {
        arr[count++] = atoi(yytext);
    }
}
[ \t\n]+ { }
. { }
%%

int main() {
    yylex();
    
    if (count < 2) {
        printf("Error: Need at least 2 numbers\n");
        return 1;
    }
    
    qsort(arr, count, sizeof(int), compare);
    printf("2nd Largest number: %d\n", arr[1]);
    
    return 0;
}

int yywrap() {
    return 1;
}
