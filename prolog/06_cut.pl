% 06_cut.pl
% Slides 41, 42

% Slide 41: f with the cut
%   f(0,1) :- !.
%   f(X,5) :-.
% The second line is a syntax error, changed to a fact.
f(0,1) :- !.
f(_,5).

% Slide 42: bubble sort
bsort(L,S) :- append(U,[A,B|V],L), B<A, !,
    append(U,[B,A|V],M), bsort(M,S).
bsort(L,L).
