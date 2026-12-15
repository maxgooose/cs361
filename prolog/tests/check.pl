% check.pl: every test prints PASS or FAIL, the query, what came back and what was expected.
% The variables of the query are printed as A, B, C (numbervars does that).

test_true(Goal)  :- run(Goal, Got), report(Goal, Got, true).
test_false(Goal) :- run(Goal, Got), report(Goal, Got, false).
test_error(Goal) :- run(Goal, Got), report(Goal, Got, error).

run(Goal, Got) :-
    catch(( \+ Goal -> Got = false ; Got = true ), _, Got = error).

report(Goal, Got, Expected) :-
    ( Got == Expected -> Result = 'PASS' ; Result = 'FAIL' ),
    numbervars(Goal, 0, _),
    format("~w | ~q | got ~w | expected ~w~n", [Result, Goal, Got, Expected]).

% test_all collects all the answers for X with findall
test_all(X, Goal, Expected) :-
    findall(X, Goal, Got),
    ( Got == Expected -> Result = 'PASS' ; Result = 'FAIL' ),
    numbervars(X-Goal, 0, _),
    format("~w | all ~q for ~q | got ~q | expected ~q~n",
           [Result, X, Goal, Got, Expected]).

section(Name) :- format("~n--- ~w ---~n", [Name]).
