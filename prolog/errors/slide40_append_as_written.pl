% Slide 40: the two clauses of append exactly as they are written.
% The first one is called append and the second one append1, so
% - append1 has no clause for [] and never succeeds,
% - the append/3 of this file replaces the built-in one and only
%   knows the case [].
% The query of the slide has no answer with either name.
append([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).

:- findall(L, append1([english,russian], [spanish], L), Answers),
   format("append1([english,russian],[spanish],L): answers ~w~n", [Answers]).
:- findall(L, append([english,russian], [spanish], L), Answers),
   format("append([english,russian],[spanish],L): answers ~w~n", [Answers]).
:- findall(Z, append1([], [spanish], Z), Answers),
   format("append1([],[spanish],Z): answers ~w~n", [Answers]).
:- findall(Z, append([], [spanish], Z), Answers),
   format("append([],[spanish],Z): answers ~w~n", [Answers]).
