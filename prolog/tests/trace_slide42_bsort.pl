% Slide 42: the trace of the query bsort([5,2,3,1], Ans).
% The lines with T are printed by SWI-Prolog while the query runs.
% Run from the prolog folder:
%   swipl -q -g halt tests/trace_slide42_bsort.pl

:- consult('../06_cut').

:- trace(bsort/2).
:- bsort([5,2,3,1], Ans), format("Ans = ~w~n", [Ans]).
