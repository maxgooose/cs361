% Tests for 05_lists.pl (slides 38, 39, 40).
% Run from the prolog folder: swipl -q -g halt tests/test_05_lists.pl

:- consult(check).
:- consult('../05_lists').

:- section("list notation (slide 38)").
% [] is the empty list
:- test_all(N, length([], N), [0]).
:- test_false([] = [_]).
% [X,Y] is a list with 2 elements
:- test_all(X-Y, [X,Y] = [a,b], [a-b]).
:- test_false([_,_] = [a]).
:- test_false([_,_] = [a,b,c]).
% [_,_,Y] is a list with 3 elements
:- test_all(Y, [_,_,Y] = [a,b,c], [c]).
:- test_false([_,_,_] = [a,b]).
% [X|Y] is a list with head X and tail Y
:- test_all(X-Y, [X|Y] = [a,b,c], [a-[b,c]]).
:- test_all(X-Y, [X|Y] = [a], [a-[]]).
:- test_false([_|_] = []).

:- section("built-in append/3 (slide 38)").
:- test_all(L, append([a,b], [c], L), [[a,b,c]]).
:- test_all(L, append([], [], L), [[]]).
:- test_true(append([a], [b], [a,b])).
:- test_false(append([a], [b], [b,a])).
% ? arguments: it also splits a list
:- test_all(X-Y, append(X, Y, [a,b]), [[]-[a,b], [a]-[b], [a,b]-[]]).

:- section("built-in length/2 (slide 38)").
:- test_all(N, length([a,b,c], N), [3]).
:- test_all(N, length([a], N), [1]).
:- test_true(length([a,b], 2)).
:- test_false(length([a,b], 3)).
% ? arguments: it also builds a list of 2 unknown elements
:- test_true((length(L, 2), L = [_,_])).

:- section("built-in reverse/2 (slide 38)").
:- test_all(L, reverse([1,2,3], L), [[3,2,1]]).
:- test_all(L, reverse([], L), [[]]).
:- test_all(L, reverse([a], L), [[a]]).
:- test_true(reverse([a,b], [b,a])).
:- test_false(reverse([a,b], [a,b])).

:- section("built-in member/2 (slide 38)").
:- test_true(member(b, [a,b,c])).
:- test_false(member(d, [a,b,c])).
:- test_false(member(a, [])).
:- test_all(X, member(X, [a,b,c]), [a,b,c]).

:- section("built-in sort/2 (slide 38)").
:- test_all(S, sort([3,1,2], S), [[1,2,3]]).
% slide 38: it removes the duplicates
:- test_all(S, sort([3,1,2,3,1], S), [[1,2,3]]).
:- test_all(S, sort([], S), [[]]).
:- test_all(S, sort([b,a,c], S), [[a,b,c]]).
:- test_false(sort([2,1], [2,1])).

:- section("my_member/2, the member of slide 39").
:- test_true(my_member(a, [a,b,c])).
:- test_true(my_member(b, [a,b,c])).
:- test_true(my_member(c, [a,b,c])).
:- test_false(my_member(d, [a,b,c])).
% empty list, list of one element
:- test_false(my_member(a, [])).
:- test_true(my_member(a, [a])).
:- test_false(my_member(b, [a])).
:- test_all(X, my_member(X, [a,b,c]), [a,b,c]).
:- test_all(X, my_member(X, []), []).
:- test_all(X, my_member(X, [a]), [a]).
% an element that is there twice is found twice
:- test_all(X, my_member(X, [a,b,a]), [a,b,a]).
:- test_all(found, my_member(a, [a,b,a]), [found, found]).
% a list inside a list is one element
:- test_true(my_member([b], [a,[b]])).
:- test_false(my_member(b, [a,[b]])).
:- test_all(X, my_member(f(X), [f(1),g(2),f(3)]), [1,3]).
% same answers as the built-in member
:- test_true((findall(X, member(X, [c,a,b,a]), L),
              findall(X, my_member(X, [c,a,b,a]), L))).

:- section("append1/3, the append of slide 40").
% slide 40: the query at the top of the drawing
:- test_all(L, append1([english,russian], [spanish], L),
            [[english,russian,spanish]]).
% the same query with the built-in append, as the slide writes it
:- test_all(L, append([english,russian], [spanish], L),
            [[english,russian,spanish]]).
% slide 40, step 1: the next call is append1([russian],[spanish],Z)
:- test_all(Z, append1([russian], [spanish], Z), [[russian,spanish]]).
:- test_all(Z, append1([russian], [spanish], [Z]), []).
:- note("the slide writes [Z] in this call. With [Z] there is no answer, because the result has 2 elements. It works with Z (line above)").
% slide 40, step 2: append([],[spanish],[Z']) gives Z' = spanish
:- test_all(Z1, append1([], [spanish], [Z1]), [spanish]).
% slide 40, step 3: the last line of the drawing
:- test_true(append1([], [spanish], [spanish])).
% empty lists, lists of one element
:- test_all(L, append1([], [], L), [[]]).
:- test_all(L, append1([], [a], L), [[a]]).
:- test_all(L, append1([a], [], L), [[a]]).
:- test_all(L, append1([a], [b], L), [[a,b]]).
:- test_all(L, append1([1,2,3], [4,5], L), [[1,2,3,4,5]]).
:- test_true(append1([1,2], [3], [1,2,3])).
:- test_false(append1([1,2], [3], [1,2])).
:- test_false(append1([1,2], [3], [3,1,2])).
:- test_false(append1([a], [], [])).
% with a variable in the first or second place
:- test_all(X, append1(X, [c], [a,b,c]), [[a,b]]).
:- test_all(Y, append1([a], Y, [a,b,c]), [[b,c]]).
:- test_all(X, append1(X, [c], [a,b]), []).
:- test_all(X-Y, append1(X, Y, [a,b]), [[]-[a,b], [a]-[b], [a,b]-[]]).
:- test_all(X-Y, append1(X, Y, []), [[]-[]]).
% same answers as the built-in append
:- test_true((findall(X-Y, append(X, Y, [1,2,3]), L),
              findall(X-Y, append1(X, Y, [1,2,3]), L))).
