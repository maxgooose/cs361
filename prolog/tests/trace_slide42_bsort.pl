% Slide 42: the trace of bsort([5,2,3,1], Ans)
:- consult('../06_cut').

:- trace(bsort/2).
:- bsort([5,2,3,1], Ans), format("Ans = ~w~n", [Ans]).
