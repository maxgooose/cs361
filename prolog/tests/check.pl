% check.pl
% The small helpers used by every test file. A test is one line of a
% test file and prints one line:
%   PASS | the query | got ... | expected ...
% or the same line starting with FAIL.
%
%   test_true(Goal)           Goal must succeed
%   test_false(Goal)          Goal must fail
%   test_error(Goal)          Goal must stop with an error
%   test_all(X, Goal, List)   all the answers for X, in the order Prolog
%                             finds them: findall(X, Goal, Answers)
%                             gives List

test_true(Goal)  :- outcome(Goal, Got), check(Goal, Got, true).
test_false(Goal) :- outcome(Goal, Got), check(Goal, Got, false).
test_error(Goal) :- outcome(Goal, Got), check(Goal, Got, error).

% '$VAR'('Answers') is printed as the variable Answers
test_all(X, Goal, Expected) :-
    findall(X, Goal, Got),
    check(findall(X, Goal, '$VAR'('Answers')), Got, Expected).

% outcome(Goal, Got): Got is true, false or error.
% \+ \+ runs Goal without keeping its bindings, so the query can still
% be printed the way it was written.
outcome(Goal, Got) :-
    catch(( \+ \+ Goal -> Got = true ; Got = false ), _, Got = error).

check(Query, Got, Expected) :-
    ( Got == Expected -> Verdict = 'PASS' ; Verdict = 'FAIL' ),
    write(Verdict), write(' | '), show(Query),
    write(' | got '), show(Got),
    write(' | expected '), show(Expected), nl.

% show(Term): print Term with the variable names used in the test file
% (X, Who, Ans). A variable without a name is printed as _.
show(Term) :-
    prolog_load_context(variable_names, Names),
    \+ \+ ( maplist(use_name, Names),
            term_variables(Term, Others),
            maplist(=('$VAR'('_')), Others),
            write_term(Term, [numbervars(true), quoted(true),
                              spacing(next_argument)]) ).

use_name(Name = Var) :- ignore(Var = '$VAR'(Name)).

% heading printed before the tests of one predicate
section(Name) :- format("~n--- ~w ---~n", [Name]).

% remark printed under a test
note(Text) :- format("note: ~w~n", [Text]).
