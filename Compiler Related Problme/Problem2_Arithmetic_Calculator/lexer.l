%{
#include "parser.tab.h"
#include <stdlib.h>
%}
%option noyywrap

%%
[0-9]+      { yylval = atoi(yytext); return NUM; }
[ \t]+     ;
\n          { return '\n'; }
"+"         { return '+'; }
"-"         { return '-'; }
"*"         { return '*'; }
"/"         { return '/'; }
"("         { return '('; }
")"         { return ')'; }

%%
