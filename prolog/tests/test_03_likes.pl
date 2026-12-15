% Tests for 03_likes.pl (slides 29, 30, 31).
% Run from the prolog folder: swipl -q -g halt tests/test_03_likes.pl

:- consult(check).

:- section("loading the file (slide 29)").
% slide 29: consult(likes). and [likes]. The file is 03_likes.pl here.
:- test_true(consult('../03_likes')).
:- test_true(['../03_likes']).

:- section("likes/2 (slides 29, 30)").
% the 3 facts
:- test_true(likes(john, mary)).
:- test_true(likes(mary, sue)).
:- test_true(likes(mary, tom)).
% slide 29: who are the people that Mary likes? X = sue, then X = tom
:- test_all(X, likes(mary, X), [sue, tom]).
:- test_all(X, likes(john, X), [mary]).
:- test_all(X, likes(X, mary), [john]).
:- test_all(X, likes(X, tom), [mary]).
:- test_all(X, likes(sue, X), []).
:- test_all(X, likes(X, john), []).
:- test_all(X-Y, likes(X, Y), [john-mary, mary-sue, mary-tom]).
:- test_all(X, likes(X, X), []).
% likes is not symmetric
:- test_false(likes(mary, john)).
:- test_false(likes(sue, mary)).
:- test_false(likes(tom, tom)).
% two goals: X likes somebody who likes Z
:- test_all(X-Z, (likes(X, Y), likes(Y, Z)), [john-sue, john-tom]).

:- section("variables, constants, closed world (slides 30, 31)").
% a name with a capital letter is a variable, so John is not john
:- test_false(likes(mary, john)).
:- test_all(John, likes(mary, John), [sue, tom]).
% the underscore is a variable
:- test_true(likes(mary, _)).
:- test_true(likes(_, tom)).
:- test_true(likes(_, _)).
:- test_false(likes(tom, _)).
:- test_false(likes(_, john)).
% closed world: what cannot be proved is false
:- test_false(likes(john, tom)).
:- test_false(likes(john, sue)).
