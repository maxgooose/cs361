% Tests for 06_cut.pl (slides 41, 42).
% Run from the prolog folder: swipl -q -g halt tests/test_06_cut.pl

:- consult(check).
:- consult('../06_cut').

:- section("f/2 with the cut (slide 41)").
% the cut stops after f(0,1), so 5 is not given as a second answer
:- test_all(Y, f(0, Y), [1]).
:- test_all(Y, f(1, Y), [5]).
:- test_all(Y, f(7, Y), [5]).
:- test_all(Y, f(2.5, Y), [5]).
:- test_true(f(0, 1)).
:- test_true(f(3, 5)).
:- test_false(f(3, 1)).
:- test_false(f(3, 4)).
:- test_all(X, f(X, 1), [0]).
% The slide says the two versions are the same. They give the same
% answers for the queries above. The next ones give another answer
% than the version of slide 33 (see test_04_functions_and_recursion).
:- test_all(Y, f(-3, Y), [5]).
:- note("slide 33 version: no answer, because of X>0. Here the second clause takes every x that is not 0").
:- test_true(f(0, 5)).
:- note("slide 33 version: false. Here f(0,5) does not match the first clause, so the cut is not reached").
:- test_all(Y, f(a, Y), [5]).
:- note("slide 33 version: error, a>0 cannot be computed. Here nothing is computed").

:- section("bsort/2 (slide 42)").
% slide 42: Ans = [1, 2, 3, 5] and then No
:- test_all(Ans, bsort([5,2,3,1], Ans), [[1,2,3,5]]).
% slide 42: the other calls of the trace, they all exit with [1,2,3,5]
:- test_all(S, bsort([2,5,3,1], S), [[1,2,3,5]]).
:- test_all(S, bsort([2,3,5,1], S), [[1,2,3,5]]).
:- test_all(S, bsort([2,3,1,5], S), [[1,2,3,5]]).
:- test_all(S, bsort([2,1,3,5], S), [[1,2,3,5]]).
:- test_all(S, bsort([1,2,3,5], S), [[1,2,3,5]]).
% empty list, one element, two elements
:- test_all(S, bsort([], S), [[]]).
:- test_all(S, bsort([7], S), [[7]]).
:- test_all(S, bsort([1,2], S), [[1,2]]).
:- test_all(S, bsort([2,1], S), [[1,2]]).
% already sorted, sorted the other way round
:- test_all(S, bsort([1,2,3,4,5], S), [[1,2,3,4,5]]).
:- test_all(S, bsort([5,4,3,2,1], S), [[1,2,3,4,5]]).
% the duplicates stay (sort/2 removes them)
:- test_all(S, bsort([3,1,3,1], S), [[1,1,3,3]]).
:- test_all(S, bsort([4,4,4], S), [[4,4,4]]).
% negative numbers and a float
:- test_all(S, bsort([0,-2,3.5,-7], S), [[-7,-2,0,3.5]]).
:- test_true(bsort([3,1,2], [1,2,3])).
:- test_true(bsort([1,2,3], [1,2,3])).
:- test_false(bsort([3,1,2], [1,3,2])).
% because of the cut a list that is not sorted is not its own answer
:- test_false(bsort([3,1,2], [3,1,2])).
% B<A needs numbers
:- test_error(bsort([b,a], _)).
