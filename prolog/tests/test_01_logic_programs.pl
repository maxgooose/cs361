% Tests for 01_logic_programs.pl
:- consult(check).
:- consult('../01_logic_programs').

:- section("man/1 and mortal/1 (slides 7, 10)").
:- test_true(mortal(socrates)).
:- test_true(man(socrates)).
:- test_false(man(plato)).
:- test_false(mortal(plato)).
:- test_all(X, man(X), [socrates]).
:- test_all(X, mortal(X), [socrates]).
% slide 10: unify man(X) and man(socrates)
:- test_all(X, man(X) = man(socrates), [socrates]).
:- test_all(T, (man(X) = man(socrates), T = mortal(X)), [mortal(socrates)]).

:- section("p/2 and g/2 of the resolution example (slide 12)").
:- test_true(p(john, jim)).
:- test_false(p(jim, john)).
:- test_false(p(john, john)).
:- test_all(Y, p(john, Y), [jim]).
:- test_all(X, p(X, jim), [john]).
:- test_all(X-Y, p(X, Y), [john-jim]).
:- test_all(Z, p(jim, Z), []).
:- test_all(Z, p(bob, Z), []).
:- test_all(Z, g(john, Z), []).
:- test_false(g(john, jim)).
:- test_all(X-Z, g(X, Z), []).

:- section("propositional program e, f, b, c, a (slides 20, 26)").
:- test_true(e).
:- test_true(f).
:- test_true(b).
:- test_true(a).
:- test_true(c).
% slide 26: the goals <- a, b and <- e, f, b
:- test_true((a, b)).
:- test_true((e, f, b)).
:- test_true((c, a, b, e, f)).
:- test_false(\+ c).
:- test_false(\+ a).
:- test_false((e, \+ f)).
% d is not in the program
:- test_error(d).
:- test_error((c, d)).

:- section("unification with = (slide 23)").
:- test_all(X-Y, brotherof(john, X) = brotherof(Y, bill), [bill-john]).
:- test_true(b = b).
:- test_false(b = c).
:- test_false(brotherof(john, X) = brotherof(bill, X)).
:- test_false(brotherof(john, bill) = sisterof(john, bill)).
:- test_false(brotherof(john) = brotherof(john, bill)).
:- test_all(X, brotherof(X, X) = brotherof(john, john), [john]).
:- test_false(brotherof(X, X) = brotherof(john, bill)).
:- test_all(X-Y, brotherof(X, bill) = brotherof(john, Y), [john-bill]).
