% Tests for 04_functions_and_recursion.pl (slides 32 to 37).
% Run from the prolog folder:
%   swipl -q -g halt tests/test_04_functions_and_recursion.pl

:- consult(check).
:- consult('../04_functions_and_recursion').

:- section("is and the predefined functions (slide 32)").
% slide 32: X is 4+5.
:- test_all(X, X is 4+5, [9]).
% slide 32: X is sin(pi/2).
:- test_all(X, X is sin(pi/2), [1.0]).
:- test_all(X, X is 7-2, [5]).
:- test_all(X, X is 3*4, [12]).
:- test_all(X, X is 7/2, [3.5]).
:- test_all(X, X is 6/2, [3]).
:- test_all(X, X is 2^10, [1024]).
:- test_all(X, X is 2^0, [1]).
:- test_all(X, X is 7 mod 3, [1]).
:- test_all(X, X is abs(-3), [3]).
:- test_all(X, X is min(2, 5), [2]).
:- test_all(X, X is max(2, 5), [5]).
:- test_all(X, X is sign(-8), [-1]).
:- test_all(X, X is sign(0), [0]).
:- test_all(X, X is sqrt(16), [4.0]).
:- test_all(X, X is sin(0), [0.0]).
:- test_all(X, X is cos(0), [1.0]).
:- test_all(X, X is tan(0), [0.0]).
:- test_all(X, X is log(1), [0.0]).
:- test_all(X, X is exp(0), [1.0]).
% random(10) is a different number at each run, between 0 and 9
:- test_true((X is random(10), X >= 0, X =< 9)).
% is computes the right side only, = does not compute at all
:- test_true(9 is 4+5).
:- test_false(8 is 4+5).
:- test_false(4+5 is 9).
:- test_all(X, X = 4+5, [4+5]).
% the right side must be known, and dividing by 0 is an error
:- test_error(_ is _ + 1).
:- test_error(_ is 1/0).

:- section("comparisons (slide 32)").
:- test_true(4+5 =:= 9).
:- test_true(3 =:= 3.0).
:- test_false(3 =:= 4).
:- test_true(3 =\= 4).
:- test_false(4+5 =\= 9).
% \== compares the terms, it does not compute
:- test_true(a \== b).
:- test_false(a \== a).
:- test_true(4+5 \== 9).
:- test_true(2 > 1).
:- test_false(1 > 1).
:- test_true(1 < 2).
:- test_false(2 < 2).
:- test_true(2 >= 2).
:- test_false(1 >= 2).
:- test_true(2 =< 2).
:- test_false(3 =< 2).
:- test_error(_ > 1).

:- section("checking the types (slide 32)").
% slide 32: number(5)
:- test_true(number(5)).
:- test_true(number(2.5)).
:- test_false(number(a)).
:- test_false(number("5")).
:- test_true(var(_)).
:- test_false(var(a)).
:- test_false((X = 1, var(X))).
:- test_true(nonvar(a)).
:- test_false(nonvar(_)).
:- test_true(integer(3)).
:- test_false(integer(2.5)).
:- test_false(integer(a)).
:- test_true(float(2.5)).
:- test_false(float(3)).
:- test_true(atom(john)).
:- test_false(atom("Hello")).
:- test_false(atom(5)).
:- test_false(atom(_)).
:- test_true(string("Hello")).
:- test_false(string(hello)).
:- test_false(string(5)).

:- section("f/2 (slide 33)").
:- test_all(Y, f(0, Y), [1]).
:- test_all(Y, f(1, Y), [5]).
:- test_all(Y, f(7, Y), [5]).
:- test_all(Y, f(2.5, Y), [5]).
:- test_all(Y, f(-3, Y), []).
:- note("the formula says else 5, but the rule asks for X>0, so there is no answer for a negative x").
% 0.0 is not the same term as 0 and it is not > 0
:- test_all(Y, f(0.0, Y), []).
:- test_true(f(0, 1)).
:- test_false(f(0, 5)).
:- test_true(f(3, 5)).
:- test_false(f(3, 1)).
:- test_false(f(3, 4)).
:- test_all(X, f(X, 1), [0]).
% X>0 needs a number
:- test_error(f(_, 5)).
:- test_error(f(a, _)).

:- section("g/2 (slide 33)").
:- test_all(Y, g(0, Y), [0]).
:- test_all(Y, g(1, Y), [2]).
:- test_all(Y, g(3, Y), [6]).
:- test_all(Y, g(-4, Y), [-8]).
:- test_all(Y, g(2.5, Y), [5.0]).
:- test_all(Y, g(1000000, Y), [2000000]).
:- test_true(g(3, 6)).
:- test_false(g(3, 7)).
:- test_false(g(0, 1)).
% is cannot find X from Y
:- test_error(g(_, 6)).

:- section("speaks/2 (slide 34)").
% the 4 facts
:- test_true(speaks(allen, russian)).
:- test_true(speaks(bob, english)).
:- test_true(speaks(mary, russian)).
:- test_true(speaks(mary, english)).
:- test_false(speaks(bob, russian)).
:- test_false(speaks(mary, spanish)).
:- test_all(L, speaks(mary, L), [russian, english]).
:- test_all(P, speaks(P, russian), [allen, mary]).
:- test_all(P, speaks(P, english), [bob, mary]).
:- test_all(P, speaks(P, spanish), []).
:- test_all(P-L, speaks(P, L), [allen-russian, bob-english,
                                mary-russian, mary-english]).

:- section("talkswith/2 (slides 34, 36, 37)").
% slide 34: how to know who talks with who?
:- test_all(X-Y, talkswith(X, Y), [allen-mary, bob-mary,
                                   mary-allen, mary-bob]).
% slide 36: talkswith(bob,allen) fails
:- test_false(talkswith(bob, allen)).
% slide 36, steps 1 and 2: speaks(bob, L) gives L = english
:- test_all(L, speaks(bob, L), [english]).
% slide 36, steps 3 and 4: speaks(allen, english) fails
:- test_false(speaks(allen, english)).
% slide 37: talkswith(Who,allen)
:- test_all(Who, talkswith(Who, allen), [mary]).
:- note("the drawing of slide 37 stops at the first try, Who = allen, which fails. Prolog goes on and finds Who = mary").
% slide 37, steps 1 and 2: the first answer of speaks(Who, L)
:- test_all(Who-L, once(speaks(Who, L)), [allen-russian]).
% slide 37, steps 3 and 4: speaks(allen, russian) is true
:- test_all(L, speaks(allen, L), [russian]).
% slide 37, steps 5 and 6: Who \= allen fails when Who = allen
:- test_false(allen \= allen).
:- test_true(mary \= allen).
:- test_true(talkswith(allen, mary)).
:- test_true(talkswith(mary, allen)).
:- test_true(talkswith(bob, mary)).
:- test_true(talkswith(mary, bob)).
:- test_false(talkswith(allen, bob)).
% nobody talks with himself
:- test_false(talkswith(mary, mary)).
:- test_false(talkswith(allen, allen)).
:- test_all(Who, talkswith(mary, Who), [allen, bob]).
:- test_all(Who, talkswith(bob, Who), [mary]).
:- test_all(Who, talkswith(Who, sue), []).

:- section("factorial/2 (slides 34, 35)").
% slide 35: factorial(4, X) and the 5 Exit lines of its trace
:- test_all(X, factorial(4, X), [24]).
:- test_true(factorial(0, 1)).
:- test_true(factorial(1, 1)).
:- test_true(factorial(2, 2)).
:- test_true(factorial(3, 6)).
:- test_true(factorial(4, 24)).
:- test_all(X, factorial(0, X), [1]).
:- test_all(X, factorial(1, X), [1]).
:- test_all(X, factorial(2, X), [2]).
:- test_all(X, factorial(3, X), [6]).
:- test_all(X, factorial(5, X), [120]).
:- test_all(X, factorial(10, X), [3628800]).
% integers have no limit
:- test_all(X, factorial(25, X), [15511210043330985984000000]).
:- test_false(factorial(4, 25)).
:- test_false(factorial(0, 0)).
% N>0 stops a negative number
:- test_all(X, factorial(-1, X), []).
:- test_all(X, factorial(2.5, X), []).
% N>0 needs a number, so N cannot be found from the result
:- test_error(factorial(_, 24)).

:- section("fib/2 (slide 34)").
:- test_all(R, fib(0, R), [1]).
:- test_all(R, fib(1, R), [1]).
:- test_all(R, fib(2, R), [2]).
:- test_all(R, fib(3, R), [3]).
:- test_all(R, fib(4, R), [5]).
:- test_all(R, fib(5, R), [8]).
:- test_all(R, fib(6, R), [13]).
:- test_all(R, fib(10, R), [89]).
:- test_all(R, fib(15, R), [987]).
:- test_all(R, fib(20, R), [10946]).
:- test_true(fib(5, 8)).
:- test_false(fib(5, 5)).
:- test_false(fib(0, 0)).
:- test_all(R, fib(-1, R), []).
:- test_error(fib(_, 8)).
