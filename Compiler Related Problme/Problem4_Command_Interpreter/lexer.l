%{
#include <stdlib.h>
#include "parser.tab.h"
%}

%%
"print"     { return PRINT; }
"add"       { return ADD; }
"subtract"  { return SUB; }
"set"       { return SET; }
"if"        { return IF; }
"then"      { return THEN; }
"exit"      { return EXIT; }

[0-9]+      { yylval = atoi(yytext); return NUM; }
[a-zA-Z]+   { return ID; }

[ \t\n]     ;

%%

int yywrap() {
    return 1;
}
