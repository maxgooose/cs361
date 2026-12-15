% 05_lists.pl
% Slides 38 to 40

% Slide 39: member
%   member(X,[X|_]).
%   member(X,[_|Y]) :- member(X,Y).
% Renamed to my_member because member is already a built-in.
my_member(X,[X|_]).
my_member(X,[_|Y]) :- my_member(X,Y).

% Slide 40: append
%   append([],X,X).
%   append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).
% First clause renamed to append1, with two names it never finds an answer.
append1([],X,X).
append1([H|T],Y,[H|Z]) :- append1(T,Y,Z).
