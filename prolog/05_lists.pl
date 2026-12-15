% 05_lists.pl
% Slides 38 to 40: lists, member and append.
% Tests: tests/test_05_lists.pl
%
% Slide 38 has no clauses: the list notation ([], [X,Y], [_,_,Y],
% [X|Y]) and the built-ins append, length, reverse, member and sort.
% They are tested in the test file.

% Slide 39: member.
%   member(X,[X|_]).
%   member(X,[_|Y]) :- member(X,Y).
% member/2 already exists in SWI-Prolog (slide 38 lists it as a
% built-in). The same two clauses are called my_member here so that
% the slide version and the built-in can both be tested.
my_member(X,[X|_]).
my_member(X,[_|Y]) :- my_member(X,Y).

% Slide 40: append.
%   append([],X,X).
%   append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).
% As written the first clause is called append and the second one
% append1, so append1 has no clause for [] and always fails (the run
% is saved in test_output/error_slide40_append_as_written.txt).
% Corrected: the first clause is called append1 too.
append1([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).
