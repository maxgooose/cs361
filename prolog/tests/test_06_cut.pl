% Tests for 06_cut.pl
:- consult(check).
:- consult('../06_cut').

:- section("f/2 with the cut (slide 41)").
:- test_all(Y, f(0, Y), [1]).
:- test_all(Y, f(1, Y), [5]).
:- test_all(Y, f(7, Y), [5]).
:- test_all(Y, f(2.5, Y), [5]).
:- test_true(f(0, 1)).
:- test_true(f(3, 5)).
:- test_false(f(3, 1)).
:- test_false(f(3, 4)).
:- test_all(X, f(X, 1), [0]).
% these three do not give the same answer as the f of slide 33
:- test_all(Y, f(-3, Y), [5]).
:- test_true(f(0, 5)).
:- test_all(Y, f(a, Y), [5]).

:- section("bsort/2 (slide 42)").
% slide 42: the query and the other calls of the trace
:- test_all(Ans, bsort([5,2,3,1], Ans), [[1,2,3,5]]).
:- test_all(S, bsort([2,5,3,1], S), [[1,2,3,5]]).
:- test_all(S, bsort([2,3,5,1], S), [[1,2,3,5]]).
:- test_all(S, bsort([2,3,1,5], S), [[1,2,3,5]]).
:- test_all(S, bsort([2,1,3,5], S), [[1,2,3,5]]).
:- test_all(S, bsort([1,2,3,5], S), [[1,2,3,5]]).
:- test_all(S, bsort([], S), [[]]).
:- test_all(S, bsort([7], S), [[7]]).
:- test_all(S, bsort([1,2], S), [[1,2]]).
:- test_all(S, bsort([2,1], S), [[1,2]]).
:- test_all(S, bsort([1,2,3,4,5], S), [[1,2,3,4,5]]).
:- test_all(S, bsort([5,4,3,2,1], S), [[1,2,3,4,5]]).
% the duplicates stay
:- test_all(S, bsort([3,1,3,1], S), [[1,1,3,3]]).
:- test_all(S, bsort([4,4,4], S), [[4,4,4]]).
:- test_all(S, bsort([0,-2,3.5,-7], S), [[-7,-2,0,3.5]]).
:- test_true(bsort([3,1,2], [1,2,3])).
:- test_true(bsort([1,2,3], [1,2,3])).
:- test_false(bsort([3,1,2], [1,3,2])).
:- test_false(bsort([3,1,2], [3,1,2])).
% B<A needs numbers
:- test_error(bsort([b,a], _)).
