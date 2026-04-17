%{
#include "parser.tab.h"
%}
%%
"&&"      { return AND; }
"||"      { return OR; }
"!"       { return NOT; }

[0-1]     { yylval = atoi(yytext); return BOOL; }

"("       { return '('; }
")"       { return ')'; }

[ \t]     ;
"\n"      { return '\n'; }

%%

int yywrap() {
    return 1;
}
