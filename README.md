Calculator Using Lex and Yacc

A simple calculator developed using Lex and Yacc for the CSE 3527 Compiler Design Lab course.

Submitted By

- Name: Shakawat Hossain Mobin
- ID: C221196R

Instructor

Nazmus Sakib Md Adil

Features

- Addition (+)
- Subtraction (-)
- Multiplication (*)
- Division (/)
- Parentheses
- Unary minus
- Division by zero detection
- Invalid expression detection

Tools Used

- Flex
- Bison
- Clang
- Termux

Compilation and Execution

bison -y -d calc.y
flex calc.l
clang y.tab.c lex.yy.c -o calc
./calc

Sample Input and Output

Input| Output
3+4*2| 11
(2+3)*4| 20
10-5| 5
6*7| 42
-5+2| -3

Project Files

- calc.l — Lex specification
- calc.y — Yacc specification
- README.md — Project documentation
