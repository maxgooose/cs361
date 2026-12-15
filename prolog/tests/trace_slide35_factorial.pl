% Slide 35: trace(factorial/2) and then factorial(4, X)
:- consult('../04_functions_and_recursion').

:- trace(factorial/2).
:- factorial(4, X), format("X = ~w~n", [X]).
