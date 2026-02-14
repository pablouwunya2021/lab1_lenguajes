%{
#include <stdio.h>
#include <stdlib.h>
%}

/* DEFINICIONES */
ID   [a-zA-Z_][a-zA-Z0-9_]*
DIGITO      [0-9]
ENTERO      {DIGITO}+
FLOTANTE    {DIGITO}+"."{DIGITO}+
CIENTIFICO  {DIGITO}+("."{DIGITO}+)?[eE][+-]?{DIGITO}+
HEX         0[xX][0-9a-fA-F]+
CADENA   \"([^\\\"]|\\.)*\"


%%

{CIENTIFICO}   { printf("CIENTIFICO: %s\n", yytext); }
{FLOTANTE}     { printf("FLOTANTE: %s\n", yytext); }
{HEX}          { printf("HEX: %s\n", yytext); }
{ENTERO}       { printf("ENTERO: %s\n", yytext); }
{CADENA}   { printf("CADENA: %s\n", yytext); }

{ID}      { printf("IDENTIFICADOR: %s\n", yytext); }

[ \t\n]+  { /* ignorar espacios */ }

"=="    { printf("RELACIONAL ==\n"); }
"!="    { printf("RELACIONAL !=\n"); }
"<="    { printf("RELACIONAL <=\n"); }
">="    { printf("RELACIONAL >=\n"); }
"<"     { printf("RELACIONAL <\n"); }
">"     { printf("RELACIONAL >\n"); }

"&&"    { printf("LOGICO &&\n"); }
"||"    { printf("LOGICO ||\n"); }
"!"     { printf("LOGICO !\n"); }

"+"     { printf("ARITMETICO +\n"); }
"-"     { printf("ARITMETICO -\n"); }
"*"     { printf("ARITMETICO *\n"); }
"/"     { printf("ARITMETICO /\n"); }

"//".*      { /* ignorar */ }
"/*"([^*]|\*+[^*/])*\*+"/"    { /* ignorar */ }
.         { printf("CARACTER NO VALIDO: %s\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}

