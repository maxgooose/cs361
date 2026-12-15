% Slide 35: trace(factorial/2). and then the query factorial(4, X).
% The lines with T are printed by SWI-Prolog while the query runs.
% Run from the prolog folder:
%   swipl -q -g halt tests/trace_slide35_factorial.pl

:- consult('../04_functions_and_recursion').

:- trace(factorial/2).
:- factorial(4, X), format("X = ~w~n", [X]).
