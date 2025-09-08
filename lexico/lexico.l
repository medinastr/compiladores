identificador   [a-zA-Z][a-zA-Z0-9]*
numero          [0-9]*
espaco          [ \t]*
novalinha       [\n]

%{
	int nLinha = 1; /* variavel para contar numero de linhas */
%}

%x coment

%%

programa        printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
inicio        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
fimprograma     printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
leia        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
escreva        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
se        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
entao        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
senao        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
fimse        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
enquanto        printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
faca        	printf("%3d>%11s: palavra reservada\n", nLinha, yytext);
fimenquanto     printf("%3d>%11s: palavra reservada\n", nLinha, yytext);

"+"        	printf("%3d>%11s: operador de soma\n", nLinha, yytext);
"-"        	printf("%3d>%11s: operador de subtracao\n", nLinha, yytext);
"*"        	printf("%3d>%11s: operador de multiplicação\n", nLinha, yytext);
"div"      	printf("%3d>%11s: operador de divisão\n", nLinha, yytext);
">"        	printf("%3d>%11s: operador relacional maior\n", nLinha, yytext);
"<"        	printf("%3d>%11s: operador relacional menor\n", nLinha, yytext);
"="        	printf("%3d>%11s: operador relacional igual\n", nLinha, yytext);

"e"        	printf("%3d>%11s: operador lógico E\n", nLinha, yytext);
"ou"        	printf("%3d>%11s: operador lógico OU\n", nLinha, yytext);
"nao"        	printf("%3d>%11s: operador lógico NÃO\n", nLinha, yytext);

"("        	printf("%3d>%11s: simbolo abre parenteses\n", nLinha, yytext);
")"        	printf("%3d>%11s: simbolo fecha parenteses\n", nLinha, yytext);

inteiro        	printf("%3d>%11s: tipo inteiro\n", nLinha, yytext);
logico        	printf("%3d>%11s: tipo logico\n", nLinha, yytext);
"V"        	printf("%3d>%11s: constante Verdade\n", nLinha, yytext);
"F"        	printf("%3d>%11s: constante Falso\n", nLinha, yytext);
{identificador}   printf("%3d>%11s: indentificador\n", nLinha, yytext);
{numero}      	printf("%3d>%11s: numero\n", nLinha, yytext);
{espaco}	/* nada */
{novalinha}	++nLinha;
"//".*		/* nada */
"/*"		BEGIN(coment);
<coment>"*/"	BEGIN(INITIAL);
<coment>.*	/* nada */
<coment>\n	++nLinha;
.		printf("%3d>%11s: ERRO LEXICO - simbolo desconhecido!\n", nLinha, yytext);

%%

int yywrap (void) { return 1; }

int main() {
	yylex();
	printf("%d Linhas compiladas\n", nLinha);
	return 0;
}
