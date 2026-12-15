% 04_functions_and_recursion.pl
% Slides 32 to 37: arithmetic, functions written as predicates,
% talkswith, factorial and fib.
% Tests: tests/test_04_functions_and_recursion.pl
%
% Slide 32 has no clauses, only built-ins (is, the arithmetic
% functions, the comparisons, the type checks). Its examples
% X is 4+5, X is sin(pi/2) and number(5) are in the test file.

% Slide 33: explicit definition 1.
%   f(x) = if x=0 then 1 else 5
f(0,1).
f(X,5) :- X>0.

% Slide 33: explicit definition 2.
%   g(x) = 2*x
g(X,Y) :- Y is 2*X.

% Slide 34: example. Two different persons talk with each other
% when they speak the same language.
% Slides 36 and 37 follow talkswith(bob,allen) and talkswith(Who,allen).
speaks(allen,russian).
speaks(bob,english).
speaks(mary,russian).
speaks(mary,english).
talkswith(Person1,Person2):-speaks(Person1,L),
    speaks(Person2,L), Person1 \= Person2.

% Slide 34: recursive definition 1.
%   fact(n) = if n=0 then 1 else n*fact(n-1)
% Slide 35 traces factorial(4, X).
factorial(0,1).
factorial(N,Result) :- N>0, M is N-1,
    factorial(M,SubResult), Result is N*SubResult.

% Slide 34: recursive definition 2.
%   fib(n) = if n=0 then 1 else if n=1 then 1
%            else fib(n-1)+fib(n-2)
fib(0,1).
fib(1,1).
fib(N,R) :- N>1, N1 is N-1, N2 is N-2, fib(N1,R1),
    fib(N2,R2), R is R1+R2.
