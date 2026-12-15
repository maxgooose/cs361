% Tests for 02_royal_family.pl
:- consult(check).
:- consult('../02_royal_family').

:- section("p/2, parent (slide 21)").
:- test_true(p(edward7, george5)).
:- test_true(p(victoria, edward7)).
:- test_true(p(alexandra, george5)).
:- test_true(p(george6, elizabeth2)).
:- test_true(p(george5, george6)).
:- test_false(p(george5, edward7)).
:- test_false(p(victoria, george5)).
:- test_false(p(elizabeth2, charles)).
:- test_false(p(victoria, victoria)).
:- test_all(Y, p(victoria, Y), [edward7]).
:- test_all(X, p(X, george5), [edward7, alexandra]).
:- test_all(X, p(X, victoria), []).
:- test_all(Y, p(elizabeth2, Y), []).
:- test_all(X-Y, p(X, Y), [edward7-george5, victoria-edward7,
                           alexandra-george5, george6-elizabeth2,
                           george5-george6]).

:- section("g/2, grandparent (slides 21, 22, 27, 28)").
% slides 22 and 27: g(victoria, george5) and its two subgoals
:- test_true(g(victoria, george5)).
:- test_true((p(victoria, edward7), p(edward7, george5))).
:- test_all(Z, (p(victoria, Z), p(Z, george5)), [edward7]).
% slide 28: all the grandchildren of Victoria
:- test_all(X, g(victoria, X), [george5]).
:- test_true(g(edward7, george6)).
:- test_true(g(alexandra, george6)).
:- test_true(g(george5, elizabeth2)).
:- test_false(g(victoria, edward7)).
:- test_false(g(george5, victoria)).
:- test_false(g(victoria, george6)).
:- test_false(g(victoria, victoria)).
:- test_all(X, g(X, george6), [edward7, alexandra]).
:- test_all(X, g(X, elizabeth2), [george5]).
:- test_all(X, g(X, george5), [victoria]).
:- test_all(X, g(X, victoria), []).
:- test_all(X, g(elizabeth2, X), []).
:- test_all(X, g(george6, X), []).
:- test_all(X-Y, g(X, Y), [edward7-george6, victoria-george5,
                           alexandra-george6, george5-elizabeth2]).
