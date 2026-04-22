%{
#include <stdio.h>
int comments = 0;
%}

%%
"/*".*"*/" { 
    comments++; 
    printf("Comment removed: %s\n", yytext); 
}
"//".*\n { 
    comments++; 
    printf("Comment removed: %s", yytext); 
}
[^ \t\n/]+ { printf("%s ", yytext); }
[ \t]+ { printf(" "); }
\n { printf("\n"); }
. { }
%%

int main() {
    printf("Output after removing comments:\n");
    yylex();
    printf("\nTotal comments removed: %d\n", comments);
    return 0;
}

int yywrap() {
    return 1;
}
