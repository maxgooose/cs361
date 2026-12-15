% 06_cut.pl
% Slides 41 and 42: the cut.
% Tests: tests/test_06_cut.pl
%
% This file has its own f/2 (the one with the cut). The f/2 without
% the cut is in 04_functions_and_recursion.pl, so the two files are
% not loaded together.

% Slide 41: example 1.
%   f(x) = if x=0 then 1 else 5
% The slide repeats the version of slide 33
%   f(0,1).
%   f(X,5) :- X>0.
% and writes the version with the cut as
%   f(0,1) :- !.
%   f(X,5) :-.
% The last line does not load: a body is expected after :- and there
% is none (syntax error, saved in
% test_output/error_slide41_cut_as_written.txt).
% Corrected: it is a fact, with _ because the variable is not used.
f(0,1) :- !.
f(_,5).

% Slide 42: example 2, bubble sort. append is the built-in append/3.
bsort(L,S) :- append(U,[A,B|V],L), B<A, !,
    append(U,[B,A|V],M), bsort(M,S).
bsort(L,L).
