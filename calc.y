%{
#include <stdio.h>

int yylex();
void yyerror(const char *s);
%}

%token NUMBER

%left '+' '-'
%left '*' '/'
%right UMINUS

%%

input:
      | input line
      ;

line:
      '\n'
      | expr '\n' {
            printf("Result = %d\n", $1);
        }
      ;

expr:
      NUMBER { $$ = $1; }
      | expr '+' expr { $$ = $1 + $3; }
      | expr '-' expr { $$ = $1 - $3; }
      | expr '*' expr { $$ = $1 * $3; }
      | expr '/' expr {
            if ($3 == 0) {
                printf("Division by zero!\n");
                YYERROR;
            }
            else {
                $$ = $1 / $3;
            }
        }
      | '-' expr %prec UMINUS { $$ = -$2; }
      | '(' expr ')' { $$ = $2; }
      ;

%%

void yyerror(const char *s)
{
    printf("Invalid Expression!\n");
}

int main()
{
    printf("Simple Calculator\n");
    printf("Enter an expression:\n");
    yyparse();
    return 0;
}
