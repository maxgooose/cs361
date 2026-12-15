% slide40_append_as_written.pl
% Slide 40 as written: the two clauses have different names, so no answer.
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
