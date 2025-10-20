%{
    #include "sintatico.h"
    #include <stdlib.h>
    #include <stdio.h>
    void yyerror(char *);
%}

%%
"-"     { return T_MENOS; }
"+"     { return T_MAIS; }
"\n"    { return T_ENTER; }
[0-9]+  {
            yylval = atoi(yytext);
            return T_NUM;
        }
[ \t]   /* faz nada */
        yyerror("Erro léxico - símbolo desconhecido");

%%

int yywrap (void) { return 1; }