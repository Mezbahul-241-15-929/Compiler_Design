%{
#include "parser.tab.h"
%}
%%
"if"      { return IF; }
"else"    { return ELSE; }
"while"   { return WHILE; }
"int"     { return INT; }
"return"  { return RETURN; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }
[ \t\n]  ;
.        ;
%%

int yywrap() {
    return 1;
}
